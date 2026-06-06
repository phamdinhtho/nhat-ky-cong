import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/date_utils.dart';
import '../../features/attendance/domain/entities/attendance.dart';
import 'attendance_chip.dart';

/// Card hiển thị 1 bản ghi chấm công — thanh màu bên trái + thông tin.
///
/// Dùng trong: AttendanceHistoryScreen, StatsScreen.
class TimeEntryCard extends StatelessWidget {
  const TimeEntryCard({
    super.key,
    required this.attendance,
    this.onTap,
    this.onEdit,
  });

  final Attendance attendance;
  final VoidCallback? onTap;
  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cs = Theme.of(context).colorScheme;
    final statusColor = _statusColor(attendance.status);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: AppRadius.cardRadius,
          color: isDark ? AppColors.darkSurface : AppColors.surface,
          border: Border.all(
            color: isDark ? AppColors.darkOutline : AppColors.outlineVariant,
          ),
        ),
        child: IntrinsicHeight(
          child: Row(
            children: [
              // Left color bar
              Container(
                width: 4,
                decoration: BoxDecoration(
                  color: statusColor,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(AppRadius.card),
                    bottomLeft: Radius.circular(AppRadius.card),
                  ),
                ),
              ),

              // Content
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm + AppSpacing.xs,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Date + Status chip
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              AppDateUtils.formatFullDate(
                                  attendance.checkInTime),
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                          ),
                          AttendanceChip(status: attendance.status),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xs),

                      // Time range + duration
                      Row(
                        children: [
                          Icon(
                            Icons.login_rounded,
                            size: 14,
                            color: cs.onSurfaceVariant,
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          Text(
                            AppDateUtils.formatTime(attendance.checkInTime),
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(fontWeight: FontWeight.w500),
                          ),
                          if (attendance.checkOutTime != null) ...[
                            Text(
                              '  →  ',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: cs.onSurfaceVariant),
                            ),
                            Icon(
                              Icons.logout_rounded,
                              size: 14,
                              color: cs.onSurfaceVariant,
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            Text(
                              AppDateUtils.formatTime(
                                  attendance.checkOutTime!),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(fontWeight: FontWeight.w500),
                            ),
                          ],
                          const Spacer(),
                          // Duration
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.sm,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: statusColor.withValues(alpha: 0.08),
                              borderRadius:
                                  BorderRadius.circular(AppRadius.chip),
                            ),
                            child: Text(
                              AppDateUtils.formatHoursMinutes(
                                  attendance.workingDuration),
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: statusColor,
                              ),
                            ),
                          ),
                        ],
                      ),

                      // Project tag
                      if (attendance.projectTag != null) ...[
                        const SizedBox(height: AppSpacing.xs),
                        Row(
                          children: [
                            Icon(
                              Icons.folder_outlined,
                              size: 12,
                              color: cs.onSurfaceVariant,
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            Text(
                              attendance.projectTag!,
                              style:
                                  Theme.of(context).textTheme.bodySmall?.copyWith(
                                        color: cs.onSurfaceVariant,
                                      ),
                            ),
                          ],
                        ),
                      ],

                      // Note
                      if (attendance.note != null &&
                          attendance.note!.isNotEmpty) ...[
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          attendance.note!,
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: cs.onSurfaceVariant,
                                    fontStyle: FontStyle.italic,
                                  ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
              ),

              // Edit button
              if (onEdit != null)
                IconButton(
                  icon: Icon(
                    Icons.edit_outlined,
                    size: 18,
                    color: cs.onSurfaceVariant,
                  ),
                  onPressed: onEdit,
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Color _statusColor(AttendanceStatus status) => switch (status) {
        AttendanceStatus.present => AppColors.present,
        AttendanceStatus.late => AppColors.late,
        AttendanceStatus.absent => AppColors.absent,
        AttendanceStatus.halfDay => AppColors.halfDay,
      };
}
