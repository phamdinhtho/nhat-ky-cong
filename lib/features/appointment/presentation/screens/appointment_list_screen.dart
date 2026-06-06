import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../shared/widgets/empty_view.dart';
import '../../../../shared/widgets/error_view.dart';
import '../../../../shared/widgets/loading_view.dart';
import '../../domain/entities/appointment.dart';
import '../controllers/appointment_controller.dart';

class AppointmentListScreen extends ConsumerWidget {
  const AppointmentListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appointmentControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Lịch hẹn')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(AppRoutes.appointmentNew),
        icon: const Icon(Icons.add),
        label: const Text('Thêm lịch'),
      ),
      body: state.when(
        loading: () => const LoadingView(),
        error: (e, _) => ErrorView(
          message: e.toString(),
          onRetry: () => ref.invalidate(appointmentControllerProvider),
        ),
        data: (list) => list.isEmpty
            ? EmptyView(
                message: 'Chưa có lịch hẹn nào\nNhấn + để tạo lịch hẹn đầu tiên',
                icon: Icons.event_note_outlined,
                actionLabel: 'Thêm lịch hẹn',
                onAction: () => context.push(AppRoutes.appointmentNew),
              )
            : RefreshIndicator(
                onRefresh: () => ref.read(appointmentControllerProvider.notifier).refresh(),
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
                  itemCount: list.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (_, i) => _AppointmentCard(
                    appointment: list[i],
                    onDelete: () => ref
                        .read(appointmentControllerProvider.notifier)
                        .delete(list[i].id),
                    onEdit: () => context.push(
                      AppRoutes.appointmentEdit.replaceAll(':id', list[i].id),
                    ),
                  ),
                ),
              ),
      ),
    );
  }
}

class _AppointmentCard extends StatelessWidget {
  const _AppointmentCard({
    required this.appointment,
    required this.onDelete,
    required this.onEdit,
  });

  final Appointment appointment;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isToday = AppDateUtils.isToday(appointment.startTime);

    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: isToday
                ? colorScheme.primaryContainer
                : colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${appointment.startTime.day}',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: isToday ? colorScheme.primary : null,
                ),
              ),
              Text(
                'Th.${appointment.startTime.month}',
                style: TextStyle(fontSize: 10, color: colorScheme.onSurfaceVariant),
              ),
            ],
          ),
        ),
        title: Text(appointment.title, style: Theme.of(context).textTheme.titleSmall),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppDateUtils.formatTime(appointment.startTime),
              style: Theme.of(context).textTheme.bodySmall,
            ),
            if (appointment.recurrence != RecurrenceType.none)
              Text(
                appointment.recurrence.label,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppColors.info,
                    ),
              ),
            if (appointment.isLunarDate)
              Text(
                'Âm lịch',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppColors.lunarRed,
                    ),
              ),
          ],
        ),
        trailing: PopupMenuButton(
          itemBuilder: (_) => [
            const PopupMenuItem(value: 'edit', child: Text('Chỉnh sửa')),
            const PopupMenuItem(value: 'delete', child: Text('Xóa')),
          ],
          onSelected: (val) {
            if (val == 'edit') onEdit();
            if (val == 'delete') onDelete();
          },
        ),
      ),
    );
  }
}
