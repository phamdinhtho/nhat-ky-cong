import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/empty_view.dart';
import '../../../../shared/widgets/error_view.dart';
import '../../../../shared/widgets/loading_view.dart';
import '../../../../shared/widgets/time_entry_card.dart';
import '../controllers/attendance_controller.dart';

class AttendanceHistoryScreen extends ConsumerWidget {
  const AttendanceHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(attendanceControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lịch sử chấm công'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list_rounded),
            tooltip: 'Lọc',
            onPressed: () {/* TODO: filter bottom sheet */},
          ),
          const SizedBox(width: AppSpacing.xs),
        ],
      ),
      body: state.when(
        loading: () => const LoadingView(),
        error: (e, _) => ErrorView(
          message: e.toString(),
          onRetry: () => ref.invalidate(attendanceControllerProvider),
        ),
        data: (list) => list.isEmpty
            ? const EmptyView(
                message: 'Chưa có dữ liệu chấm công',
                icon: Icons.history_toggle_off_rounded,
              )
            : RefreshIndicator(
                onRefresh: () async =>
                    ref.invalidate(attendanceControllerProvider),
                child: ListView.separated(
                  padding: AppSpacing.pagePadding,
                  itemCount: list.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(height: AppSpacing.sm),
                  itemBuilder: (_, i) {
                    final delay = (40 * i.clamp(0, 12)).ms;
                    return TimeEntryCard(attendance: list[i])
                        .animate(delay: delay)
                        .fadeIn(duration: 220.ms)
                        .slideY(
                          begin: 0.05,
                          end: 0,
                          duration: 220.ms,
                          curve: Curves.easeOut,
                        );
                  },
                ),
              ),
      ),
    );
  }
}
