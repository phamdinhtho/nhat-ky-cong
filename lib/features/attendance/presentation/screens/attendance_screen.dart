import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../core/utils/lunar_utils.dart';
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

    final isCheckedIn =
        todayState.valueOrNull != null && !todayState.valueOrNull!.isCheckedOut;

    final weekTotal = weekAttendanceState.valueOrNull?.fold<Duration>(
          Duration.zero,
          (sum, a) => sum + a.workingDuration,
        ) ??
        Duration.zero;

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: AppSpacing.md,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Chấm công',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Text(
              '${now._fullWeekday}, ${AppDateUtils.formatShortDate(now)}  ·  ☽ ${lunar.day} t.${lunar.month}',
              style: AppTextStyles.lunarDate(isDark: isDark),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.history_rounded),
            tooltip: 'Lịch sử',
            onPressed: () => context.push(AppRoutes.attendanceHistory),
          ),
          const SizedBox(width: AppSpacing.xs),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(todayAttendanceControllerProvider);
          ref.invalidate(attendanceControllerProvider);
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: AppSpacing.pagePadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Hero status card — AnimatedSwitcher for smooth check-in transition
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 380),
                transitionBuilder: (child, animation) => FadeTransition(
                  opacity: animation,
                  child: ScaleTransition(
                    scale: Tween<double>(begin: 0.94, end: 1.0).animate(
                      CurvedAnimation(parent: animation, curve: Curves.easeOut),
                    ),
                    child: child,
                  ),
                ),
                child: _StatusCard(
                  key: ValueKey(isCheckedIn),
                  isCheckedIn: isCheckedIn,
                  timer: timer,
                  checkInTime: todayState.valueOrNull?.checkInTime,
                  isDark: isDark,
                ),
              ).animate().fadeIn(duration: 300.ms).slideY(begin: 0.04, end: 0),
              const SizedBox(height: AppSpacing.lg),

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
              ).animate(delay: 80.ms).fadeIn(duration: 260.ms).slideY(begin: 0.04, end: 0),
              const SizedBox(height: AppSpacing.lg),

              // Summary stats
              AttendanceSummaryCard(
                todayAttendance: todayState.valueOrNull,
                weekTotal: weekTotal,
              ).animate(delay: 160.ms).fadeIn(duration: 260.ms).slideY(begin: 0.04, end: 0),

              // Lunar info chips
              if (lunar.solarTerm != null || lunar.isHoliday) ...[
                const SizedBox(height: AppSpacing.md),
                _LunarInfoChip(lunar: lunar)
                    .animate(delay: 240.ms)
                    .fadeIn(duration: 200.ms),
              ],
              const SizedBox(height: AppSpacing.xl),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Hero card ─────────────────────────────────────────────────────────────────

class _StatusCard extends StatelessWidget {
  const _StatusCard({
    super.key,
    required this.isCheckedIn,
    required this.timer,
    required this.checkInTime,
    required this.isDark,
  });

  final bool isCheckedIn;
  final Duration timer;
  final DateTime? checkInTime;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    if (isCheckedIn) {
      return _CheckedInCard(timer: timer, checkInTime: checkInTime!, isDark: isDark);
    }
    return _ReadyCard(isDark: isDark);
  }
}

class _CheckedInCard extends StatelessWidget {
  const _CheckedInCard({
    required this.timer,
    required this.checkInTime,
    required this.isDark,
  });

  final Duration timer;
  final DateTime checkInTime;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xl,
      ),
      decoration: BoxDecoration(
        borderRadius: AppRadius.cardLargeRadius,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [const Color(0xFF312E81), const Color(0xFF1E1B4B)]
              : [AppColors.primary, const Color(0xFF3730A3)],
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const _StatusDot(active: true),
              Text(
                'Đang làm việc',
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                'Vào ${AppDateUtils.formatTime(checkInTime)}',
                style: const TextStyle(
                  color: Colors.white60,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            AppDateUtils.formatDuration(timer),
            style: AppTextStyles.timerDisplay(
              fontSize: 52,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Nhấn nút bên dưới để kết thúc ca',
            style: const TextStyle(color: Colors.white54, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _ReadyCard extends StatelessWidget {
  const _ReadyCard({required this.isDark});

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xl,
      ),
      decoration: BoxDecoration(
        borderRadius: AppRadius.cardLargeRadius,
        color: isDark ? AppColors.darkSurfaceVariant : AppColors.surfaceVariant,
        border: Border.all(
          color: isDark ? AppColors.darkOutline : AppColors.outlineVariant,
        ),
      ),
      child: Column(
        children: [
          Icon(
            Icons.schedule_rounded,
            size: 40,
            color: cs.onSurfaceVariant,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Chưa bắt đầu làm việc',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: cs.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Nhấn nút bên dưới để check-in',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: cs.onSurfaceVariant.withValues(alpha: 0.6),
                ),
          ),
        ],
      ),
    );
  }
}

class _StatusDot extends StatelessWidget {
  const _StatusDot({required this.active});

  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: active ? AppColors.successLight : Colors.white30,
      ),
    );
  }
}

// ── Lunar info chip ───────────────────────────────────────────────────────────

class _LunarInfoChip extends StatelessWidget {
  const _LunarInfoChip({required this.lunar});

  final LunarDate lunar;

  @override
  Widget build(BuildContext context) {
    final text = lunar.holidayName ?? lunar.solarTerm ?? '';
    final color = lunar.isHoliday ? AppColors.holiday : AppColors.lunarGold;
    final icon = lunar.isHoliday
        ? Icons.celebration_outlined
        : Icons.wb_sunny_outlined;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: AppRadius.chipRadius,
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: AppSpacing.xs),
          Text(
            text,
            style: TextStyle(
              color: color,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Extension ─────────────────────────────────────────────────────────────────

extension _WeekdayExt on DateTime {
  String get _fullWeekday {
    const days = ['Thứ 2', 'Thứ 3', 'Thứ 4', 'Thứ 5', 'Thứ 6', 'Thứ 7', 'Chủ nhật'];
    return days[weekday - 1];
  }
}
