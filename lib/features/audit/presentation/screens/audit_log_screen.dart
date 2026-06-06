import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../shared/widgets/empty_view.dart';
import '../../../../shared/widgets/error_view.dart';
import '../../../../shared/widgets/loading_view.dart';
import '../../domain/entities/audit_log.dart';
import '../controllers/audit_log_controller.dart';

class AuditLogScreen extends ConsumerStatefulWidget {
  const AuditLogScreen({super.key});

  @override
  ConsumerState<AuditLogScreen> createState() => _AuditLogScreenState();
}

class _AuditLogScreenState extends ConsumerState<AuditLogScreen> {
  AuditAction? _filter;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(auditLogControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nhật ký hoạt động'),
        actions: [
          PopupMenuButton<AuditAction?>(
            icon: Icon(
              _filter != null
                  ? Icons.filter_list
                  : Icons.filter_list_outlined,
              color: _filter != null
                  ? Theme.of(context).colorScheme.primary
                  : null,
            ),
            initialValue: _filter,
            onSelected: (action) {
              setState(() => _filter = action);
              ref
                  .read(auditLogControllerProvider.notifier)
                  .filterByAction(action);
            },
            itemBuilder: (_) => [
              const PopupMenuItem(value: null, child: Text('Tất cả')),
              ...AuditAction.values.map(
                (a) => PopupMenuItem(value: a, child: Text(a.label)),
              ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.delete_sweep_outlined),
            tooltip: 'Xoá tất cả',
            onPressed: () => _confirmClear(context),
          ),
        ],
      ),
      body: state.when(
        loading: () => const LoadingView(),
        error: (e, _) => ErrorView(
          message: e.toString(),
          onRetry: () =>
              ref.read(auditLogControllerProvider.notifier).refresh(),
        ),
        data: (logs) => logs.isEmpty
            ? EmptyView(
                message: _filter != null
                    ? 'Không có bản ghi nào cho bộ lọc này'
                    : 'Chưa có hoạt động nào được ghi lại',
                icon: Icons.history_toggle_off_outlined,
              )
            : ListView.separated(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: logs.length,
                separatorBuilder: (_, __) =>
                    const Divider(height: 1, indent: 56),
                itemBuilder: (_, i) => _AuditLogTile(log: logs[i]),
              ),
      ),
    );
  }

  Future<void> _confirmClear(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Xoá nhật ký'),
        content: const Text('Bạn có chắc muốn xoá toàn bộ nhật ký hoạt động?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Huỷ'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Xoá tất cả'),
          ),
        ],
      ),
    );
    if (ok == true) {
      await ref.read(auditLogControllerProvider.notifier).clearAll();
    }
  }
}

class _AuditLogTile extends StatelessWidget {
  const _AuditLogTile({required this.log});

  final AuditLog log;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListTile(
      leading: CircleAvatar(
        radius: 20,
        backgroundColor: _actionColor(log.action, colorScheme).withValues(alpha: 0.15),
        child: Icon(
          _actionIcon(log.action),
          size: 18,
          color: _actionColor(log.action, colorScheme),
        ),
      ),
      title: Text(log.action.label,
          style: Theme.of(context).textTheme.bodyMedium),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            log.actorName,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          if (log.details != null)
            Text(
              log.details!,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
        ],
      ),
      trailing: Text(
        AppDateUtils.formatDateTime(log.timestamp),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
        textAlign: TextAlign.right,
      ),
      isThreeLine: log.details != null,
    );
  }

  Color _actionColor(AuditAction action, ColorScheme cs) => switch (action) {
        AuditAction.checkIn || AuditAction.checkOut => cs.primary,
        AuditAction.approveLeave => cs.tertiary,
        AuditAction.rejectLeave ||
        AuditAction.deleteAppointment =>
          cs.error,
        AuditAction.login || AuditAction.logout => cs.secondary,
        _ => cs.outline,
      };

  IconData _actionIcon(AuditAction action) => switch (action) {
        AuditAction.checkIn => Icons.login_outlined,
        AuditAction.checkOut => Icons.logout_outlined,
        AuditAction.editAttendance => Icons.edit_calendar_outlined,
        AuditAction.createLeave => Icons.beach_access_outlined,
        AuditAction.approveLeave => Icons.check_circle_outline,
        AuditAction.rejectLeave => Icons.cancel_outlined,
        AuditAction.createAppointment => Icons.event_outlined,
        AuditAction.editAppointment => Icons.edit_outlined,
        AuditAction.deleteAppointment => Icons.delete_outlined,
        AuditAction.updateSettings => Icons.settings_outlined,
        AuditAction.login => Icons.person_outline,
        AuditAction.logout => Icons.exit_to_app_outlined,
      };
}
