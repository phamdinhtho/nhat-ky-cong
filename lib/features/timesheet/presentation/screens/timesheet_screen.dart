import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/services/report_service.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/empty_view.dart';
import '../../../../shared/widgets/error_view.dart';
import '../../../../shared/widgets/loading_view.dart';
import '../../domain/entities/timesheet_entry.dart';
import '../controllers/timesheet_controller.dart';

class TimesheetScreen extends ConsumerStatefulWidget {
  const TimesheetScreen({super.key});

  @override
  ConsumerState<TimesheetScreen> createState() => _TimesheetScreenState();
}

class _TimesheetScreenState extends ConsumerState<TimesheetScreen> {
  late DateTime _weekStart;

  @override
  void initState() {
    super.initState();
    _weekStart = _mondayOf(DateTime.now());
  }

  DateTime _mondayOf(DateTime date) {
    final d = date.subtract(Duration(days: date.weekday - 1));
    return DateTime(d.year, d.month, d.day);
  }

  void _prevWeek() => setState(() => _weekStart = _weekStart.subtract(const Duration(days: 7)));
  void _nextWeek() => setState(() => _weekStart = _weekStart.add(const Duration(days: 7)));

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(timesheetControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Timesheet'),
        actions: [
          state.whenOrNull(
            data: (entries) {
              final weekEntries = _filterWeek(entries);
              if (weekEntries.isEmpty) return null;
              return IconButton(
                icon: const Icon(Icons.picture_as_pdf_outlined),
                tooltip: 'Xuất PDF',
                onPressed: () => _exportPdf(weekEntries),
              );
            },
          ) ?? const SizedBox.shrink(),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showForm(context, null),
        icon: const Icon(Icons.add),
        label: const Text('Thêm'),
      ),
      body: Column(
        children: [
          _WeekNavigator(
            weekStart: _weekStart,
            onPrev: _prevWeek,
            onNext: _nextWeek,
          ),
          Expanded(
            child: state.when(
              loading: () => const LoadingView(),
              error: (e, _) => ErrorView(
                message: e.toString(),
                onRetry: () => ref.invalidate(timesheetControllerProvider),
              ),
              data: (entries) {
                final weekEntries = _filterWeek(entries);
                if (weekEntries.isEmpty) {
                  return const EmptyView(
                    message: 'Chưa có bản ghi nào trong tuần này',
                    icon: Icons.timer_off_outlined,
                    actionLabel: 'Thêm bản ghi',
                  );
                }
                return _WeekBody(
                  weekStart: _weekStart,
                  entries: weekEntries,
                  onEdit: (e) => _showForm(context, e),
                  onDelete: (id) =>
                      ref.read(timesheetControllerProvider.notifier).delete(id),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  List<TimesheetEntry> _filterWeek(List<TimesheetEntry> all) {
    final weekEnd = _weekStart.add(const Duration(days: 7));
    return all
        .where((e) => !e.date.isBefore(_weekStart) && e.date.isBefore(weekEnd))
        .toList();
  }

  Future<void> _exportPdf(List<TimesheetEntry> entries) async {
    await ReportService().exportTimesheetPdf(
      entries,
      'Timesheet ${AppDateUtils.formatShortDate(_weekStart)} – '
      '${AppDateUtils.formatShortDate(_weekStart.add(const Duration(days: 6)))}',
    );
  }

  Future<void> _showForm(BuildContext context, TimesheetEntry? existing) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _TimesheetForm(
        existing: existing,
        onSave: (entry) async {
          final ok =
              await ref.read(timesheetControllerProvider.notifier).save(entry);
          if (ok && context.mounted) Navigator.of(context).pop();
        },
      ),
    );
  }
}

class _WeekNavigator extends StatelessWidget {
  const _WeekNavigator({
    required this.weekStart,
    required this.onPrev,
    required this.onNext,
  });

  final DateTime weekStart;
  final VoidCallback onPrev;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final weekEnd = weekStart.add(const Duration(days: 6));
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Row(
        children: [
          IconButton(
              onPressed: onPrev, icon: const Icon(Icons.chevron_left)),
          Expanded(
            child: Text(
              '${AppDateUtils.formatShortDate(weekStart)} – ${AppDateUtils.formatShortDate(weekEnd)}',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
          IconButton(
              onPressed: onNext, icon: const Icon(Icons.chevron_right)),
        ],
      ),
    );
  }
}

class _WeekBody extends StatelessWidget {
  const _WeekBody({
    required this.weekStart,
    required this.entries,
    required this.onEdit,
    required this.onDelete,
  });

  final DateTime weekStart;
  final List<TimesheetEntry> entries;
  final void Function(TimesheetEntry) onEdit;
  final Future<bool> Function(String) onDelete;

  @override
  Widget build(BuildContext context) {
    final totalDuration =
        entries.fold(Duration.zero, (sum, e) => sum + e.duration);
    final totalEarnings = entries.fold(0.0, (sum, e) => sum + e.earnings);

    final byDay = <DateTime, List<TimesheetEntry>>{};
    for (final e in entries) {
      final day = DateTime(e.date.year, e.date.month, e.date.day);
      byDay.putIfAbsent(day, () => []).add(e);
    }
    final sortedDays = byDay.keys.toList()..sort((a, b) => b.compareTo(a));

    return Column(
      children: [
        _TotalBar(
            totalDuration: totalDuration, totalEarnings: totalEarnings),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
            itemCount: sortedDays.length,
            itemBuilder: (_, i) {
              final day = sortedDays[i];
              final dayEntries = byDay[day]!;
              return _DayGroup(
                date: day,
                entries: dayEntries,
                onEdit: onEdit,
                onDelete: onDelete,
              );
            },
          ),
        ),
      ],
    );
  }
}

class _TotalBar extends StatelessWidget {
  const _TotalBar({required this.totalDuration, required this.totalEarnings});

  final Duration totalDuration;
  final double totalEarnings;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      color: colorScheme.primaryContainer.withValues(alpha: 0.4),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(children: [
            Icon(Icons.schedule, size: 16, color: colorScheme.primary),
            const SizedBox(width: 6),
            Text(AppDateUtils.formatHoursMinutes(totalDuration),
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(color: colorScheme.primary)),
          ]),
          if (totalEarnings > 0)
            Row(children: [
              Icon(Icons.attach_money, size: 16, color: colorScheme.secondary),
              const SizedBox(width: 4),
              Text(
                '${totalEarnings.toStringAsFixed(0)} VNĐ',
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(color: colorScheme.secondary),
              ),
            ]),
        ],
      ),
    );
  }
}

class _DayGroup extends StatelessWidget {
  const _DayGroup({
    required this.date,
    required this.entries,
    required this.onEdit,
    required this.onDelete,
  });

  final DateTime date;
  final List<TimesheetEntry> entries;
  final void Function(TimesheetEntry) onEdit;
  final Future<bool> Function(String) onDelete;

  @override
  Widget build(BuildContext context) {
    final dayDuration =
        entries.fold(Duration.zero, (s, e) => s + e.duration);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(0, 12, 0, 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppDateUtils.formatFullDate(date),
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
              ),
              Text(
                AppDateUtils.formatHoursMinutes(dayDuration),
                style: Theme.of(context).textTheme.labelMedium,
              ),
            ],
          ),
        ),
        ...entries.map((e) => _EntryCard(
              entry: e,
              onEdit: () => onEdit(e),
              onDelete: () => onDelete(e.id),
            )),
      ],
    );
  }
}

class _EntryCard extends StatelessWidget {
  const _EntryCard({
    required this.entry,
    required this.onEdit,
    required this.onDelete,
  });

  final TimesheetEntry entry;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.only(bottom: 6),
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        leading: CircleAvatar(
          radius: 20,
          backgroundColor: colorScheme.secondaryContainer,
          child: Text(
            AppDateUtils.formatHoursMinutes(entry.duration).replaceAll(' ', '\n'),
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 10, color: colorScheme.secondary),
          ),
        ),
        title: Text(entry.projectName,
            style: Theme.of(context).textTheme.bodyMedium),
        subtitle: entry.description != null
            ? Text(entry.description!,
                style: Theme.of(context).textTheme.bodySmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis)
            : null,
        trailing: PopupMenuButton(
          itemBuilder: (_) => const [
            PopupMenuItem(value: 'edit', child: Text('Chỉnh sửa')),
            PopupMenuItem(value: 'delete', child: Text('Xoá')),
          ],
          onSelected: (v) {
            if (v == 'edit') onEdit();
            if (v == 'delete') onDelete();
          },
        ),
      ),
    );
  }
}

class _TimesheetForm extends ConsumerStatefulWidget {
  const _TimesheetForm({this.existing, required this.onSave});

  final TimesheetEntry? existing;
  final Future<void> Function(TimesheetEntry) onSave;

  @override
  ConsumerState<_TimesheetForm> createState() => _TimesheetFormState();
}

class _TimesheetFormState extends ConsumerState<_TimesheetForm> {
  final _projectCtrl = TextEditingController();
  final _clientCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  late DateTime _date;
  int _hours = 1;
  int _minutes = 0;
  double? _rate;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _projectCtrl.text = e?.projectName ?? '';
    _clientCtrl.text = e?.clientName ?? '';
    _descCtrl.text = e?.description ?? '';
    _date = e?.date ?? DateTime.now();
    _hours = e?.duration.inHours ?? 1;
    _minutes = e != null ? e.duration.inMinutes % 60 : 0;
    _rate = e?.hourlyRate;
  }

  @override
  void dispose() {
    _projectCtrl.dispose();
    _clientCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null && mounted) setState(() => _date = picked);
  }

  Future<void> _submit() async {
    if (_projectCtrl.text.trim().isEmpty) return;
    setState(() => _isLoading = true);
    final entry = TimesheetEntry(
      id: widget.existing?.id ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      date: _date,
      projectName: _projectCtrl.text.trim(),
      clientName: _clientCtrl.text.trim().isEmpty
          ? null
          : _clientCtrl.text.trim(),
      description: _descCtrl.text.trim().isEmpty
          ? null
          : _descCtrl.text.trim(),
      duration: Duration(hours: _hours, minutes: _minutes),
      hourlyRate: _rate,
    );
    await widget.onSave(entry);
    if (mounted) setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
          16, 16, 16, MediaQuery.of(context).viewInsets.bottom + 16),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.existing == null ? 'Thêm bản ghi' : 'Chỉnh sửa',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _projectCtrl,
              decoration: const InputDecoration(
                labelText: 'Dự án / Công việc *',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _clientCtrl,
              decoration: const InputDecoration(
                labelText: 'Khách hàng (tuỳ chọn)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _descCtrl,
              decoration: const InputDecoration(
                labelText: 'Mô tả (tuỳ chọn)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            // Date picker
            InkWell(
              onTap: _pickDate,
              borderRadius: BorderRadius.circular(8),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(
                      color: Theme.of(context).colorScheme.outline),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_today_outlined, size: 18),
                    const SizedBox(width: 8),
                    Text(AppDateUtils.formatFullDate(_date)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Duration picker
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Giờ',
                          style: Theme.of(context).textTheme.labelSmall),
                      Slider(
                        value: _hours.toDouble(),
                        min: 0,
                        max: 12,
                        divisions: 12,
                        label: '$_hours giờ',
                        onChanged: (v) => setState(() => _hours = v.round()),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Phút',
                          style: Theme.of(context).textTheme.labelSmall),
                      Slider(
                        value: _minutes.toDouble(),
                        min: 0,
                        max: 55,
                        divisions: 11,
                        label: '$_minutes phút',
                        onChanged: (v) =>
                            setState(() => _minutes = v.round()),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Text(
              'Thời gian: ${_hours}h ${_minutes.toString().padLeft(2, '0')}m',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 16),
            AppButton(
              label: widget.existing == null ? 'Thêm bản ghi' : 'Lưu thay đổi',
              isLoading: _isLoading,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
