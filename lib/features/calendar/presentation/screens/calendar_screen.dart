import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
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
        ],
      ),
      body: Column(
        children: [
          // Month navigation
          _MonthHeader(state: calState, ctrl: ctrl),
          // Weekday labels
          const _WeekdayRow(),
          // Calendar grid
          _CalendarGrid(state: calState, ctrl: ctrl),
          const Divider(height: 1),
          // Selected day info
          Expanded(child: _SelectedDayInfo(date: calState.selectedDay, lunar: lunar)),
        ],
      ),
    );
  }
}

class _MonthHeader extends StatelessWidget {
  const _MonthHeader({required this.state, required this.ctrl});

  final CalendarState state;
  final CalendarController ctrl;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        children: [
          IconButton(icon: const Icon(Icons.chevron_left), onPressed: ctrl.previousMonth),
          Expanded(
            child: Text(
              AppDateUtils.formatMonthYear(state.focusedMonth),
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
          ),
          IconButton(icon: const Icon(Icons.chevron_right), onPressed: ctrl.nextMonth),
        ],
      ),
    );
  }
}

class _WeekdayRow extends StatelessWidget {
  const _WeekdayRow();

  @override
  Widget build(BuildContext context) {
    const days = ['T2', 'T3', 'T4', 'T5', 'T6', 'T7', 'CN'];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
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
                          fontWeight: FontWeight.w600,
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

class _CalendarGrid extends StatelessWidget {
  const _CalendarGrid({required this.state, required this.ctrl});

  final CalendarState state;
  final CalendarController ctrl;

  @override
  Widget build(BuildContext context) {
    final year = state.focusedMonth.year;
    final month = state.focusedMonth.month;
    final firstDay = DateTime(year, month, 1);
    // Monday = 1, so offset = weekday - 1
    final startOffset = (firstDay.weekday - 1) % 7;
    final daysInMonth = DateTime(year, month + 1, 0).day;
    final totalCells = startOffset + daysInMonth;
    final rows = (totalCells / 7).ceil();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: List.generate(rows, (row) {
          return Row(
            children: List.generate(7, (col) {
              final idx = row * 7 + col;
              final dayNum = idx - startOffset + 1;
              if (dayNum < 1 || dayNum > daysInMonth) {
                return const Expanded(child: SizedBox(height: 52));
              }
              final date = DateTime(year, month, dayNum);
              final lunar = convertSolar2Lunar(dayNum, month, year);
              final isSelected = date.year == state.selectedDay.year &&
                  date.month == state.selectedDay.month &&
                  date.day == state.selectedDay.day;
              final isToday = AppDateUtils.isToday(date);
              final isSunday = date.weekday == DateTime.sunday;

              return Expanded(
                child: GestureDetector(
                  onTap: () => ctrl.selectDay(date),
                  child: Container(
                    height: 52,
                    margin: const EdgeInsets.all(2),
                    decoration: isSelected
                        ? BoxDecoration(
                            color: Theme.of(context).colorScheme.primary,
                            borderRadius: BorderRadius.circular(10),
                          )
                        : isToday
                            ? BoxDecoration(
                                border: Border.all(
                                    color: Theme.of(context).colorScheme.primary),
                                borderRadius: BorderRadius.circular(10),
                              )
                            : null,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '$dayNum',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: isSelected
                                ? Colors.white
                                : isSunday || lunar.isHoliday
                                    ? AppColors.holiday
                                    : null,
                          ),
                        ),
                        Text(
                          '${lunar.day}',
                          style: TextStyle(
                            fontSize: 9,
                            color: isSelected
                                ? Colors.white70
                                : lunar.isHoliday
                                    ? AppColors.lunarRed
                                    : Theme.of(context).colorScheme.onSurfaceVariant,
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

class _SelectedDayInfo extends StatelessWidget {
  const _SelectedDayInfo({required this.date, required this.lunar});

  final DateTime date;
  final LunarDate lunar;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppDateUtils.formatFullDate(date),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 4),
          Text(
            'Âm lịch: ${lunar.day} tháng ${lunar.monthName}${lunar.isLeapMonth ? " (Nhuận)" : ""} năm ${lunar.canChiYear}',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.lunarRed),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 4,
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
                  color: AppColors.lunarGold,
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
                  color: AppColors.auspicious,
                  icon: Icons.star_outline,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.label, required this.color, required this.icon});

  final String label;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(label, style: TextStyle(color: color, fontSize: 12)),
        ],
      ),
    );
  }
}
