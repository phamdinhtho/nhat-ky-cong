import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../core/utils/lunar_utils.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/error_view.dart';
import '../../../../shared/widgets/loading_view.dart';
import '../controllers/attendance_controller.dart';
import '../controllers/attendance_timer_controller.dart';
import '../widgets/check_in_button.dart';
import '../widgets/attendance_summary_card.dart';

class AttendanceScreen extends ConsumerStatefulWidget {
  const AttendanceScreen({super.key});

  @override
  ConsumerState<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends ConsumerState<AttendanceScreen> {
  bool _actionLoading = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _syncTimer());
  }

  void _syncTimer() {
    final today = ref.read(todayAttendanceControllerProvider).valueOrNull;
    if (today != null && !today.isCheckedOut) {
      ref.read(attendanceTimerControllerProvider.notifier).start(today.checkInTime);
    }
  }

  Future<void> _handleCheckAction() async {
    setState(() => _actionLoading = true);
    final today = ref.read(todayAttendanceControllerProvider).valueOrNull;
    bool ok;
    if (today == null || today.isCheckedOut) {
      ok = await ref.read(attendanceControllerProvider.notifier).checkIn();
      if (ok) {
        final fresh = ref.read(todayAttendanceControllerProvider).valueOrNull;
        if (fresh != null) {
          ref.read(attendanceTimerControllerProvider.notifier).start(fresh.checkInTime);
        }
      }
    } else {
      ref.read(attendanceTimerControllerProvider.notifier).stop();
      ok = await ref.read(attendanceControllerProvider.notifier).checkOut(today.id);
    }
    if (mounted) setState(() => _actionLoading = false);
    if (ok) ref.invalidate(todayAttendanceControllerProvider);
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final lunar = convertSolar2Lunar(now.day, now.month, now.year);
    final todayState = ref.watch(todayAttendanceControllerProvider);
    final timer = ref.watch(attendanceTimerControllerProvider);
    final weekAttendanceState = ref.watch(attendanceControllerProvider);

    final isCheckedIn = todayState.valueOrNull != null && !todayState.valueOrNull!.isCheckedOut;

    final weekTotal = weekAttendanceState.valueOrNull?.fold<Duration>(
          Duration.zero,
          (sum, a) => sum + a.workingDuration,
        ) ??
        Duration.zero;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chấm công'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history_outlined),
            onPressed: () => context.push(AppRoutes.attendanceHistory),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(todayAttendanceControllerProvider);
          ref.invalidate(attendanceControllerProvider);
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Date + Lunar
              _DateHeader(now: now, lunar: lunar),
              const SizedBox(height: 32),

              // Timer display
              if (isCheckedIn) ...[
                Text(
                  AppDateUtils.formatDuration(timer),
                  style: Theme.of(context).textTheme.displayMedium?.copyWith(
                        fontWeight: FontWeight.w300,
                        letterSpacing: 4,
                        color: AppColors.primary,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Đang làm việc',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.present,
                      ),
                ),
                const SizedBox(height: 24),
              ] else ...[
                const SizedBox(height: 16),
              ],

              // Big check-in/out button
              todayState.when(
                loading: () => const LoadingView(),
                error: (e, _) => ErrorView(
                  message: e.toString(),
                  onRetry: () => ref.invalidate(todayAttendanceControllerProvider),
                ),
                data: (_) => CheckInButton(
                  isCheckedIn: isCheckedIn,
                  isLoading: _actionLoading,
                  onPressed: _handleCheckAction,
                ),
              ),

              if (isCheckedIn && todayState.valueOrNull != null) ...[
                const SizedBox(height: 12),
                Text(
                  'Check-in lúc ${AppDateUtils.formatTime(todayState.valueOrNull!.checkInTime)}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
              ],

              const SizedBox(height: 32),

              // Summary card
              AttendanceSummaryCard(
                todayAttendance: todayState.valueOrNull,
                weekTotal: weekTotal,
              ),

              // Lunar info
              if (lunar.solarTerm != null || lunar.isHoliday) ...[
                const SizedBox(height: 16),
                _LunarInfoChip(lunar: lunar),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _DateHeader extends StatelessWidget {
  const _DateHeader({required this.now, required this.lunar});

  final DateTime now;
  final LunarDate lunar;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          now.fullWeekday,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
        Text(
          AppDateUtils.formatShortDate(now),
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 4),
        Text(
          '${lunar.day} tháng ${lunar.monthName} • ${lunar.canChiYear}',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.lunarRed,
              ),
        ),
      ],
    );
  }
}

class _LunarInfoChip extends StatelessWidget {
  const _LunarInfoChip({required this.lunar});

  final LunarDate lunar;

  @override
  Widget build(BuildContext context) {
    final text = lunar.holidayName ?? lunar.solarTerm ?? '';
    return Chip(
      label: Text(text),
      avatar: Icon(
        lunar.isHoliday ? Icons.celebration_outlined : Icons.wb_sunny_outlined,
        size: 16,
        color: lunar.isHoliday ? AppColors.holiday : AppColors.lunarGold,
      ),
      backgroundColor: lunar.isHoliday
          ? AppColors.holiday.withValues(alpha: 0.1)
          : AppColors.lunarGold.withValues(alpha: 0.1),
    );
  }
}

extension _WeekdayExt on DateTime {
  String get fullWeekday {
    const days = ['Thứ 2', 'Thứ 3', 'Thứ 4', 'Thứ 5', 'Thứ 6', 'Thứ 7', 'Chủ nhật'];
    return days[weekday - 1];
  }
}
