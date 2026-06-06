import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../domain/entities/appointment.dart';
import '../controllers/appointment_controller.dart';

class AppointmentFormScreen extends ConsumerStatefulWidget {
  const AppointmentFormScreen({super.key, this.appointmentId});

  final String? appointmentId;

  @override
  ConsumerState<AppointmentFormScreen> createState() => _AppointmentFormScreenState();
}

class _AppointmentFormScreenState extends ConsumerState<AppointmentFormScreen> {
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _participantCtrl = TextEditingController();
  DateTime _startTime = DateTime.now().add(const Duration(hours: 1));
  RecurrenceType _recurrence = RecurrenceType.none;
  bool _isLunarDate = false;
  int? _reminderMinutes = 15;
  bool _isLoading = false;
  final List<String> _participants = [];

  bool get _isEditing => widget.appointmentId != null;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _participantCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDateTime() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _startTime,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_startTime),
    );
    if (time == null || !mounted) return;
    setState(() {
      _startTime = DateTime(date.year, date.month, date.day, time.hour, time.minute);
    });
  }

  void _addParticipant() {
    final name = _participantCtrl.text.trim();
    if (name.isEmpty || _participants.contains(name)) return;
    setState(() {
      _participants.add(name);
      _participantCtrl.clear();
    });
  }

  Future<void> _save() async {
    if (_titleCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng nhập tiêu đề')),
      );
      return;
    }
    setState(() => _isLoading = true);

    final appointment = Appointment(
      id: widget.appointmentId ?? DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleCtrl.text.trim(),
      description: _descCtrl.text.trim().isEmpty ? null : _descCtrl.text.trim(),
      startTime: _startTime,
      recurrence: _recurrence,
      isLunarDate: _isLunarDate,
      reminderMinutes: _reminderMinutes,
      participants: List<String>.from(_participants),
    );

    final ok = _isEditing
        ? await ref.read(appointmentControllerProvider.notifier).editAppointment(appointment)
        : await ref.read(appointmentControllerProvider.notifier).create(appointment);

    if (!mounted) return;
    setState(() => _isLoading = false);
    if (ok) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Chỉnh sửa lịch hẹn' : 'Lịch hẹn mới'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppTextField(label: 'Tiêu đề *', controller: _titleCtrl),
            const SizedBox(height: 16),
            AppTextField(label: 'Ghi chú', controller: _descCtrl, maxLines: 3),
            const SizedBox(height: 16),

            // Date/time picker
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.access_time_outlined),
              title: Text(AppDateUtils.formatShortDate(_startTime)),
              subtitle: Text(AppDateUtils.formatTime(_startTime)),
              trailing: const Icon(Icons.chevron_right),
              onTap: _pickDateTime,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: Theme.of(context).colorScheme.outlineVariant),
              ),
            ),
            const SizedBox(height: 16),

            // Lunar date toggle
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Tính theo âm lịch'),
              subtitle: const Text('Nhắc lặp theo ngày âm hàng năm'),
              value: _isLunarDate,
              onChanged: (v) => setState(() => _isLunarDate = v),
            ),
            const Divider(),

            // Recurrence
            Text('Lặp lại', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: RecurrenceType.values.map((r) {
                return ChoiceChip(
                  label: Text(r.label),
                  selected: _recurrence == r,
                  onSelected: (_) => setState(() => _recurrence = r),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),

            // Reminder
            Text('Nhắc nhở trước', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                _ReminderChip(minutes: null, selected: _reminderMinutes == null,
                    onTap: () => setState(() => _reminderMinutes = null)),
                _ReminderChip(minutes: 5, selected: _reminderMinutes == 5,
                    onTap: () => setState(() => _reminderMinutes = 5)),
                _ReminderChip(minutes: 15, selected: _reminderMinutes == 15,
                    onTap: () => setState(() => _reminderMinutes = 15)),
                _ReminderChip(minutes: 30, selected: _reminderMinutes == 30,
                    onTap: () => setState(() => _reminderMinutes = 30)),
                _ReminderChip(minutes: 60, selected: _reminderMinutes == 60,
                    onTap: () => setState(() => _reminderMinutes = 60)),
              ],
            ),
            const SizedBox(height: 16),
            const Divider(),

            // Participants (group appointment)
            Text('Người tham dự', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _participantCtrl,
                    decoration: const InputDecoration(
                      hintText: 'Tên hoặc email...',
                      border: OutlineInputBorder(),
                      isDense: true,
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    ),
                    onSubmitted: (_) => _addParticipant(),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filled(
                  onPressed: _addParticipant,
                  icon: const Icon(Icons.person_add_outlined),
                ),
              ],
            ),
            if (_participants.isNotEmpty) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: _participants
                    .map((p) => Chip(
                          label: Text(p),
                          deleteIcon: const Icon(Icons.close, size: 16),
                          onDeleted: () =>
                              setState(() => _participants.remove(p)),
                        ))
                    .toList(),
              ),
            ],
            const SizedBox(height: 32),

            AppButton(label: 'Lưu lịch hẹn', isLoading: _isLoading, onPressed: _save),
          ],
        ),
      ),
    );
  }
}

class _ReminderChip extends StatelessWidget {
  const _ReminderChip({this.minutes, required this.selected, required this.onTap});

  final int? minutes;
  final bool selected;
  final VoidCallback onTap;

  String get _label {
    if (minutes == null) return 'Không';
    if (minutes! < 60) return '$minutes phút';
    return '${minutes! ~/ 60} giờ';
  }

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(label: Text(_label), selected: selected, onSelected: (_) => onTap());
  }
}
