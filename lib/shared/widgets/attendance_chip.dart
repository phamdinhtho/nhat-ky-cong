import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../features/attendance/domain/entities/attendance.dart';

/// Status chip cho trạng thái chấm công — present / late / absent / halfDay.
///
/// Compact (mặc định): icon + label nhỏ.
/// Với [large: true]: phóng to dùng trong detail view.
class AttendanceChip extends StatelessWidget {
  const AttendanceChip({
    super.key,
    required this.status,
    this.large = false,
  });

  final AttendanceStatus status;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final config = _config(status);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: large ? AppSpacing.md : AppSpacing.sm,
        vertical: large ? AppSpacing.xs + 2 : 3,
      ),
      decoration: BoxDecoration(
        color: config.color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(
          large ? AppRadius.input : AppRadius.chip + 2,
        ),
        border: Border.all(
          color: config.color.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            config.icon,
            size: large ? 14 : 11,
            color: config.color,
          ),
          SizedBox(width: large ? AppSpacing.xs : 3),
          Text(
            status.label,
            style: AppTextStyles.statusLabel(
              fontSize: large ? 13 : 10,
            ).copyWith(color: config.color),
          ),
        ],
      ),
    );
  }

  _ChipConfig _config(AttendanceStatus status) => switch (status) {
        AttendanceStatus.present => const _ChipConfig(
            color: AppColors.present,
            icon: Icons.check_circle_outline_rounded,
          ),
        AttendanceStatus.late => const _ChipConfig(
            color: AppColors.late,
            icon: Icons.schedule_rounded,
          ),
        AttendanceStatus.absent => const _ChipConfig(
            color: AppColors.absent,
            icon: Icons.cancel_outlined,
          ),
        AttendanceStatus.halfDay => const _ChipConfig(
            color: AppColors.halfDay,
            icon: Icons.timelapse_rounded,
          ),
      };
}

class _ChipConfig {
  const _ChipConfig({required this.color, required this.icon});
  final Color color;
  final IconData icon;
}
