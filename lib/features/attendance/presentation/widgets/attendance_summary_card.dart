import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/date_utils.dart';
import '../../domain/entities/attendance.dart';

class AttendanceSummaryCard extends StatelessWidget {
  const AttendanceSummaryCard({
    super.key,
    required this.todayAttendance,
    required this.weekTotal,
  });

  final Attendance? todayAttendance;
  final Duration weekTotal;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: _StatItem(
                label: 'Hôm nay',
                value: todayAttendance != null
                    ? AppDateUtils.formatHoursMinutes(todayAttendance!.workingDuration)
                    : '--',
                icon: Icons.today_outlined,
                color: colorScheme.primary,
              ),
            ),
            Container(width: 1, height: 48, color: colorScheme.outlineVariant),
            Expanded(
              child: _StatItem(
                label: 'Tuần này',
                value: AppDateUtils.formatHoursMinutes(weekTotal),
                icon: Icons.calendar_view_week_outlined,
                color: colorScheme.secondary,
              ),
            ),
            Container(width: 1, height: 48, color: colorScheme.outlineVariant),
            Expanded(
              child: _StatItem(
                label: 'Trạng thái',
                value: todayAttendance?.status.label ?? 'Chưa vào',
                icon: Icons.circle,
                color: _statusColor(todayAttendance?.status),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _statusColor(AttendanceStatus? status) => switch (status) {
        AttendanceStatus.present => AppColors.present,
        AttendanceStatus.late => AppColors.late,
        AttendanceStatus.absent => AppColors.absent,
        AttendanceStatus.halfDay => AppColors.halfDay,
        null => Colors.grey,
      };
}

class _StatItem extends StatelessWidget {
  const _StatItem({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(height: 4),
        Text(value, style: Theme.of(context).textTheme.titleSmall),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
      ],
    );
  }
}
