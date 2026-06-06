import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared/widgets/empty_view.dart';
import '../../../../shared/widgets/error_view.dart';
import '../../../../shared/widgets/loading_view.dart';
import '../../domain/entities/work_shift.dart';
import '../controllers/shift_controller.dart';

class ShiftScreen extends ConsumerWidget {
  const ShiftScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(shiftControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Quản lý ca làm việc')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showShiftForm(context, ref, null),
        icon: const Icon(Icons.add),
        label: const Text('Thêm ca'),
      ),
      body: state.when(
        loading: () => const LoadingView(),
        error: (e, _) => ErrorView(message: e.toString()),
        data: (shifts) => shifts.isEmpty
            ? const EmptyView(
                message: 'Chưa có ca làm việc nào',
                icon: Icons.schedule_outlined,
              )
            : ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
                itemCount: shifts.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (_, i) => _ShiftCard(
                  shift: shifts[i],
                  onEdit: () => _showShiftForm(context, ref, shifts[i]),
                  onDelete: shifts[i].isDefault
                      ? null
                      : () => ref
                          .read(shiftControllerProvider.notifier)
                          .deleteShift(shifts[i].id),
                ),
              ),
      ),
    );
  }

  Future<void> _showShiftForm(
      BuildContext context, WidgetRef ref, WorkShift? existing) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _ShiftForm(
        existing: existing,
        onSave: (s) async {
          await ref.read(shiftControllerProvider.notifier).saveShift(s);
          if (context.mounted) Navigator.of(context).pop();
        },
      ),
    );
  }
}

class _ShiftCard extends StatelessWidget {
  const _ShiftCard({required this.shift, required this.onEdit, this.onDelete});

  final WorkShift shift;
  final VoidCallback onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final days = const ['', 'T2', 'T3', 'T4', 'T5', 'T6', 'T7', 'CN'];

    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: colorScheme.primaryContainer,
          child: Icon(_shiftIcon(shift.type),
              color: colorScheme.primary, size: 20),
        ),
        title: Row(
          children: [
            Text(shift.name),
            if (shift.isDefault) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text('Mặc định',
                    style: TextStyle(fontSize: 10, color: colorScheme.primary)),
              ),
            ],
          ],
        ),
        subtitle: Text(
          '${shift.startTime} – ${shift.endTime}  •  '
          '${shift.workdays.map((d) => days[d]).join(', ')}',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        trailing: PopupMenuButton(
          itemBuilder: (_) => [
            const PopupMenuItem(value: 'edit', child: Text('Chỉnh sửa')),
            if (onDelete != null)
              const PopupMenuItem(value: 'delete', child: Text('Xoá')),
          ],
          onSelected: (v) {
            if (v == 'edit') onEdit();
            if (v == 'delete') onDelete?.call();
          },
        ),
      ),
    );
  }

  IconData _shiftIcon(ShiftType type) => switch (type) {
        ShiftType.morning => Icons.wb_sunny_outlined,
        ShiftType.afternoon => Icons.wb_cloudy_outlined,
        ShiftType.night => Icons.nights_stay_outlined,
        ShiftType.fullDay => Icons.today_outlined,
        ShiftType.custom => Icons.tune_outlined,
      };
}

class _ShiftForm extends StatefulWidget {
  const _ShiftForm({this.existing, required this.onSave});

  final WorkShift? existing;
  final Future<void> Function(WorkShift) onSave;

  @override
  State<_ShiftForm> createState() => _ShiftFormState();
}

class _ShiftFormState extends State<_ShiftForm> {
  late final TextEditingController _nameCtrl;
  late String _startTime;
  late String _endTime;
  late ShiftType _type;
  late Set<int> _workdays;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _nameCtrl = TextEditingController(text: e?.name ?? '');
    _startTime = e?.startTime ?? '08:00';
    _endTime = e?.endTime ?? '17:30';
    _type = e?.type ?? ShiftType.fullDay;
    _workdays = Set<int>.from(e?.workdays ?? [1, 2, 3, 4, 5]);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickTime(bool isStart) async {
    final s = (isStart ? _startTime : _endTime).split(':');
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: int.parse(s[0]), minute: int.parse(s[1])),
      builder: (ctx, child) => MediaQuery(
        data: MediaQuery.of(ctx).copyWith(alwaysUse24HourFormat: true),
        child: child!,
      ),
    );
    if (picked == null || !mounted) return;
    final t =
        '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
    setState(() => isStart ? _startTime = t : _endTime = t);
  }

  @override
  Widget build(BuildContext context) {
    const dayLabels = ['', 'T2', 'T3', 'T4', 'T5', 'T6', 'T7', 'CN'];

    return Padding(
      padding: EdgeInsets.fromLTRB(
          16, 16, 16, MediaQuery.of(context).viewInsets.bottom + 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.existing == null ? 'Thêm ca làm việc' : 'Chỉnh sửa ca',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 16),
          TextField(
            controller: _nameCtrl,
            decoration:
                const InputDecoration(labelText: 'Tên ca *', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Bắt đầu'),
                trailing: Text(_startTime),
                onTap: () => _pickTime(true),
              ),
            ),
            Expanded(
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Kết thúc'),
                trailing: Text(_endTime),
                onTap: () => _pickTime(false),
              ),
            ),
          ]),
          const SizedBox(height: 8),
          Text('Ngày làm việc', style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 4),
          Wrap(
            spacing: 6,
            children: List.generate(7, (i) {
              final day = i + 1;
              return FilterChip(
                label: Text(dayLabels[day]),
                selected: _workdays.contains(day),
                onSelected: (v) => setState(() =>
                    v ? _workdays.add(day) : _workdays.remove(day)),
              );
            }),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: _isLoading
                  ? null
                  : () async {
                      if (_nameCtrl.text.trim().isEmpty) return;
                      setState(() => _isLoading = true);
                      final shift = WorkShift(
                        id: widget.existing?.id ??
                            DateTime.now().millisecondsSinceEpoch.toString(),
                        name: _nameCtrl.text.trim(),
                        type: _type,
                        startTime: _startTime,
                        endTime: _endTime,
                        workdays: _workdays.toList()..sort(),
                      );
                      await widget.onSave(shift);
                      if (mounted) setState(() => _isLoading = false);
                    },
              child: Text(_isLoading ? 'Đang lưu...' : 'Lưu ca làm việc'),
            ),
          ),
        ],
      ),
    );
  }
}
