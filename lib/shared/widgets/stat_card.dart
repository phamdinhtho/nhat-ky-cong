import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';

/// Hero stat card — số lớn + label + trend indicator.
///
/// Dùng trong: StatsScreen, AttendanceSummary, Dashboard.
class StatCard extends StatelessWidget {
  const StatCard({
    super.key,
    required this.value,
    required this.label,
    this.sublabel,
    this.icon,
    this.trend,
    this.color,
    this.onTap,
  });

  final String value;
  final String label;

  /// Dòng phụ nhỏ, ví dụ "so với tuần trước"
  final String? sublabel;

  /// Icon nhỏ bên cạnh label
  final IconData? icon;

  /// Positive = tăng, negative = giảm, null = không hiển thị
  final double? trend;

  /// Màu accent của card (mặc định là primary)
  final Color? color;

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accentColor = color ?? cs.primary;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: AppSpacing.cardPadding,
        decoration: BoxDecoration(
          borderRadius: AppRadius.cardRadius,
          color: isDark ? AppColors.darkSurface : AppColors.surface,
          border: Border.all(
            color: isDark ? AppColors.darkOutline : AppColors.outlineVariant,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Label row
            Row(
              children: [
                if (icon != null) ...[
                  Icon(icon, size: 14, color: accentColor),
                  const SizedBox(width: AppSpacing.xs),
                ],
                Expanded(
                  child: Text(
                    label,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color: cs.onSurfaceVariant,
                        ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (trend != null) _TrendBadge(trend: trend!),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),

            // Hero value
            Text(
              value,
              style: AppTextStyles.statHero(
                fontSize: 28,
                color: accentColor,
                isDark: isDark,
              ),
            ),

            // Sublabel
            if (sublabel != null) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(
                sublabel!,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: cs.onSurfaceVariant,
                    ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _TrendBadge extends StatelessWidget {
  const _TrendBadge({required this.trend});

  final double trend;

  @override
  Widget build(BuildContext context) {
    final isPositive = trend >= 0;
    final color = isPositive ? AppColors.success : AppColors.error;
    final icon =
        isPositive ? Icons.trending_up_rounded : Icons.trending_down_rounded;
    final label = '${isPositive ? '+' : ''}${trend.toStringAsFixed(0)}%';

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs + 2,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppRadius.chip),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
