import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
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
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        borderRadius: AppRadius.cardRadius,
        color: isDark ? AppColors.darkSurface : AppColors.surface,
        border: Border.all(
          color: isDark ? AppColors.darkOutline : AppColors.outlineVariant,
        ),
      ),
      child: Column(
        children: [
          // Row 1
          IntrinsicHeight(
            child: Row(
              children: [
                Expanded(
                  child: _StatCell(
                    label: 'Hôm nay',
                    value: todayAttendance != null
                        ? AppDateUtils.formatHoursMinutes(
                            todayAttendance!.workingDuration)
                        : '--',
                    icon: Icons.today_outlined,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                _VertDivider(),
                Expanded(
                  child: _StatCell(
                    label: 'Tuần này',
                    value: AppDateUtils.formatHoursMinutes(weekTotal),
                    icon: Icons.calendar_view_week_outlined,
                    color: AppColors.secondary,
                  ),
                ),
              ],
            ),
          ),
          Divider(
            height: 1,
            color: isDark ? AppColors.darkOutline : AppColors.outlineVariant,
          ),
          // Row 2
          IntrinsicHeight(
            child: Row(
              children: [
                Expanded(
                  child: _StatCell(
                    label: 'Trạng thái',
                    value: todayAttendance?.status.label ?? 'Chưa vào',
                    icon: Icons.circle,
                    color: _statusColor(todayAttendance?.status),
                  ),
                ),
                _VertDivider(),
                Expanded(
                  child: _StatCell(
                    label: 'Ca làm việc',
                    value: todayAttendance?.checkInTime != null
                        ? AppDateUtils.formatTime(todayAttendance!.checkInTime)
                        : '--:--',
                    icon: Icons.login_rounded,
                    color: AppColors.info,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _statusColor(AttendanceStatus? status) => switch (status) {
        AttendanceStatus.present => AppColors.present,
        AttendanceStatus.late => AppColors.late,
        AttendanceStatus.absent => AppColors.absent,
        AttendanceStatus.halfDay => AppColors.halfDay,
        null => AppColors.onSurfaceVariant,
      };
}

class _VertDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return VerticalDivider(
      width: 1,
      color: isDark ? AppColors.darkOutline : AppColors.outlineVariant,
    );
  }
}

class _StatCell extends StatelessWidget {
  const _StatCell({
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
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.md,
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppRadius.chip),
            ),
            child: Icon(icon, size: 18, color: color),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  value,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  label,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
