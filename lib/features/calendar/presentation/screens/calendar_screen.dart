import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../core/utils/lunar_utils.dart';
import '../controllers/calendar_controller.dart';

class CalendarScreen extends ConsumerWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final calState = ref.watch(calendarControllerProvider);
    final ctrl = ref.read(calendarControllerProvider.notifier);
    final lunar = ctrl.getLunarDate(calState.selectedDay);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lịch âm dương'),
        actions: [
          TextButton(
            onPressed: ctrl.goToToday,
            child: const Text('Hôm nay'),
          ),
          const SizedBox(width: AppSpacing.xs),
        ],
      ),
      body: Column(
        children: [
          _MonthHeader(state: calState, ctrl: ctrl),
          const _WeekdayRow(),
          _CalendarGrid(state: calState, ctrl: ctrl),
          Divider(
            height: 1,
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
          Expanded(
            child: _SelectedDayInfo(date: calState.selectedDay, lunar: lunar),
          ),
        ],
      ),
    );
  }
}

// ── Month header ──────────────────────────────────────────────────────────────

class _MonthHeader extends StatelessWidget {
  const _MonthHeader({required this.state, required this.ctrl});

  final CalendarState state;
  final CalendarController ctrl;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.sm,
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.chevron_left_rounded),
            onPressed: ctrl.previousMonth,
          ),
          Expanded(
            child: Text(
              AppDateUtils.formatMonthYear(state.focusedMonth),
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right_rounded),
            onPressed: ctrl.nextMonth,
          ),
        ],
      ),
    );
  }
}

// ── Weekday row ───────────────────────────────────────────────────────────────

class _WeekdayRow extends StatelessWidget {
  const _WeekdayRow();

  @override
  Widget build(BuildContext context) {
    const days = ['T2', 'T3', 'T4', 'T5', 'T6', 'T7', 'CN'];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      child: Row(
        children: days
            .map(
              (d) => Expanded(
                child: Center(
                  child: Text(
                    d,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: d == 'CN'
                              ? AppColors.holiday
                              : Theme.of(context).colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.3,
                        ),
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

// ── Calendar grid ─────────────────────────────────────────────────────────────

class _CalendarGrid extends StatelessWidget {
  const _CalendarGrid({required this.state, required this.ctrl});

  final CalendarState state;
  final CalendarController ctrl;

  @override
  Widget build(BuildContext context) {
    final year = state.focusedMonth.year;
    final month = state.focusedMonth.month;
    final firstDay = DateTime(year, month, 1);
    final startOffset = (firstDay.weekday - 1) % 7;
    final daysInMonth = DateTime(year, month + 1, 0).day;
    final totalCells = startOffset + daysInMonth;
    final rows = (totalCells / 7).ceil();
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      child: Column(
        children: List.generate(rows, (row) {
          return Row(
            children: List.generate(7, (col) {
              final idx = row * 7 + col;
              final dayNum = idx - startOffset + 1;
              if (dayNum < 1 || dayNum > daysInMonth) {
                return const Expanded(child: SizedBox(height: 60));
              }
              final date = DateTime(year, month, dayNum);
              final lunar = convertSolar2Lunar(dayNum, month, year);
              final isSelected = date.year == state.selectedDay.year &&
                  date.month == state.selectedDay.month &&
                  date.day == state.selectedDay.day;
              final isToday = AppDateUtils.isToday(date);
              final isSunday = date.weekday == DateTime.sunday;
              final isAuspicious = isAuspiciousDay(lunar.day);

              return Expanded(
                child: GestureDetector(
                  onTap: () => ctrl.selectDay(date),
                  child: Container(
                    height: 60,
                    margin: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? cs.primary
                          : isToday
                              ? cs.primary.withValues(alpha: 0.08)
                              : null,
                      borderRadius: BorderRadius.circular(AppRadius.input),
                      border: isToday && !isSelected
                          ? Border.all(color: cs.primary, width: 1.5)
                          : null,
                    ),
                    child: Stack(
                      children: [
                        // Auspicious day: small gold dot top-left
                        if (isAuspicious && !isSelected)
                          Positioned(
                            top: 4,
                            left: 5,
                            child: Container(
                              width: 5,
                              height: 5,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.lunarGold
                                    .withValues(alpha: isDark ? 0.8 : 0.7),
                              ),
                            ),
                          ),

                        // Day number + lunar number
                        Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '$dayNum',
                                style: AppTextStyles.calendarDay(
                                  isToday: isToday,
                                  isSelected: isSelected,
                                  color: isSelected
                                      ? Colors.white
                                      : isSunday || lunar.isHoliday
                                          ? AppColors.holiday
                                          : cs.onSurface,
                                ),
                              ),
                              Text(
                                '${lunar.day}',
                                style: TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.w400,
                                  color: isSelected
                                      ? Colors.white70
                                      : lunar.isHoliday
                                          ? AppColors.lunarRed
                                          : AppColors.lunarGold
                                              .withValues(alpha: isDark ? 0.7 : 0.8),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          );
        }),
      ),
    );
  }
}

// ── Selected day info panel ───────────────────────────────────────────────────

class _SelectedDayInfo extends StatelessWidget {
  const _SelectedDayInfo({required this.date, required this.lunar});

  final DateTime date;
  final LunarDate lunar;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SingleChildScrollView(
      padding: AppSpacing.pagePadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Solar date
          Text(
            AppDateUtils.formatFullDate(date),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: AppSpacing.xs),

          // Lunar date — amber color (brand accent)
          Row(
            children: [
              Text(
                '☽ ',
                style: AppTextStyles.lunarDate(isDark: isDark),
              ),
              Expanded(
                child: Text(
                  'Âm lịch: ${lunar.day} tháng ${lunar.monthName}'
                  '${lunar.isLeapMonth ? " (Nhuận)" : ""} năm ${lunar.canChiYear}',
                  style: AppTextStyles.lunarDate(isDark: isDark),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),

          // Info chips
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              if (lunar.isHoliday)
                _InfoChip(
                  label: lunar.holidayName ?? 'Ngày lễ',
                  color: AppColors.holiday,
                  icon: Icons.celebration_outlined,
                ),
              if (lunar.solarTerm != null)
                _InfoChip(
                  label: lunar.solarTerm!,
                  color: AppColors.solarTerm,
                  icon: Icons.wb_sunny_outlined,
                ),
              _InfoChip(
                label: '${lunar.can} ${lunar.chi}',
                color: Theme.of(context).colorScheme.secondary,
                icon: Icons.calendar_today_outlined,
              ),
              if (isAuspiciousDay(lunar.day))
                _InfoChip(
                  label: 'Ngày Hoàng đạo',
                  color: AppColors.lunarGold,
                  icon: Icons.star_rounded,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({
    required this.label,
    required this.color,
    required this.icon,
  });

  final String label;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm + AppSpacing.xs,
        vertical: AppSpacing.sm - AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: AppSpacing.xs),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
