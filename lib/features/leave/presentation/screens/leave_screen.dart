import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../shared/widgets/empty_view.dart';
import '../../../../shared/widgets/error_view.dart';
import '../../../../shared/widgets/loading_view.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../domain/entities/leave_request.dart';
import '../controllers/leave_controller.dart';

class LeaveScreen extends ConsumerWidget {
  const LeaveScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(leaveControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Nghỉ phép')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showLeaveForm(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Xin nghỉ'),
      ),
      body: state.when(
        loading: () => const LoadingView(),
        error: (e, _) => ErrorView(
          message: e.toString(),
          onRetry: () => ref.invalidate(leaveControllerProvider),
        ),
        data: (list) => list.isEmpty
            ? const EmptyView(
                message: 'Chưa có đơn nghỉ phép nào',
                icon: Icons.beach_access_outlined,
              )
            : ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
                itemCount: list.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (_, i) => _LeaveCard(
                  request: list[i],
                  onCancel: list[i].isPending
                      ? () => ref
                          .read(leaveControllerProvider.notifier)
                          .cancel(list[i].id)
                      : null,
                ),
              ),
      ),
    );
  }

  Future<void> _showLeaveForm(BuildContext context, WidgetRef ref) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _LeaveForm(
        onSubmit: (r) async {
          final ok = await ref.read(leaveControllerProvider.notifier).submit(r);
          if (ok && context.mounted) Navigator.of(context).pop();
        },
      ),
    );
  }
}

class _LeaveCard extends StatelessWidget {
  const _LeaveCard({required this.request, this.onCancel});

  final LeaveRequest request;
  final VoidCallback? onCancel;

  Color _statusColor(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return switch (request.status) {
      LeaveStatus.pending => cs.tertiary,
      LeaveStatus.approved => cs.primary,
      LeaveStatus.rejected => cs.error,
    };
  }

  @override
  Widget build(BuildContext context) {
    final color = _statusColor(context);
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.15),
          child: Icon(_typeIcon(request.type), color: color, size: 20),
        ),
        title: Text(request.type.label),
        subtitle: Text(
          '${AppDateUtils.formatShortDate(request.startDate)} → '
          '${AppDateUtils.formatShortDate(request.endDate)}'
          ' (${request.daysCount} ngày)',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                request.status.label,
                style: TextStyle(fontSize: 11, color: color),
              ),
            ),
            if (onCancel != null) ...[
              const SizedBox(height: 4),
              GestureDetector(
                onTap: onCancel,
                child: Text(
                  'Huỷ',
                  style: TextStyle(
                    fontSize: 11,
                    color: Theme.of(context).colorScheme.error,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  IconData _typeIcon(LeaveType type) => switch (type) {
        LeaveType.annual => Icons.beach_access,
        LeaveType.sick => Icons.sick_outlined,
        LeaveType.unpaid => Icons.money_off_outlined,
        LeaveType.holiday => Icons.celebration_outlined,
        LeaveType.other => Icons.event_busy_outlined,
      };
}

class _LeaveForm extends StatefulWidget {
  const _LeaveForm({required this.onSubmit});

  final Future<void> Function(LeaveRequest) onSubmit;

  @override
  State<_LeaveForm> createState() => _LeaveFormState();
}

class _LeaveFormState extends State<_LeaveForm> {
  final _reasonCtrl = TextEditingController();
  DateTime _startDate = DateTime.now();
  DateTime _endDate = DateTime.now();
  LeaveType _type = LeaveType.annual;
  bool _isLoading = false;

  @override
  void dispose() {
    _reasonCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate(bool isStart) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isStart ? _startDate : _endDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked == null || !mounted) return;
    setState(() {
      if (isStart) {
        _startDate = picked;
        if (_endDate.isBefore(_startDate)) _endDate = _startDate;
      } else {
        _endDate = picked;
        if (_startDate.isAfter(_endDate)) _startDate = _endDate;
      }
    });
  }

  Future<void> _submit() async {
    setState(() => _isLoading = true);
    final req = LeaveRequest(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: 'current_user',
      startDate: _startDate,
      endDate: _endDate,
      type: _type,
      status: LeaveStatus.pending,
      reason: _reasonCtrl.text.trim().isEmpty ? null : _reasonCtrl.text.trim(),
    );
    await widget.onSubmit(req);
    if (mounted) setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final days = LeaveRequest(
      id: '',
      userId: '',
      startDate: _startDate,
      endDate: _endDate,
      type: _type,
      status: LeaveStatus.pending,
    ).daysCount;

    return Padding(
      padding: EdgeInsets.fromLTRB(
          16, 16, 16, MediaQuery.of(context).viewInsets.bottom + 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Đơn nghỉ phép', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 16),
          DropdownButtonFormField<LeaveType>(
            initialValue: _type,
            decoration: const InputDecoration(
              labelText: 'Loại nghỉ',
              border: OutlineInputBorder(),
            ),
            items: LeaveType.values
                .map((t) => DropdownMenuItem(value: t, child: Text(t.label)))
                .toList(),
            onChanged: (v) => setState(() => _type = v!),
          ),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(
              child: _DateTile(
                label: 'Từ ngày',
                date: _startDate,
                onTap: () => _pickDate(true),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _DateTile(
                label: 'Đến ngày',
                date: _endDate,
                onTap: () => _pickDate(false),
              ),
            ),
          ]),
          const SizedBox(height: 4),
          Text(
            '$days ngày làm việc',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _reasonCtrl,
            maxLines: 2,
            decoration: const InputDecoration(
              labelText: 'Lý do (tuỳ chọn)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          AppButton(
            label: 'Gửi đơn nghỉ',
            isLoading: _isLoading,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}

class _DateTile extends StatelessWidget {
  const _DateTile({required this.label, required this.date, required this.onTap});

  final String label;
  final DateTime date;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(color: Theme.of(context).colorScheme.outline),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: Theme.of(context).textTheme.labelSmall),
              const SizedBox(height: 4),
              Text(AppDateUtils.formatShortDate(date),
                  style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        ),
      );
}
