import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/lunar_utils.dart';

/// Badge hiển thị ngày âm lịch — kiểu Amber, dùng khắp nơi có ngày âm.
///
/// Ví dụ: "☽ Mùng 10 tháng Năm" hoặc gọn "☽ 10/5" tuỳ [compact].
class LunarDateBadge extends StatelessWidget {
  const LunarDateBadge({
    super.key,
    required this.lunar,
    this.compact = false,
    this.showIcon = true,
  });

  final LunarDate lunar;
  final bool compact;
  final bool showIcon;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final color = isDark ? AppColors.secondaryLight : AppColors.lunarGold;

    final text = compact
        ? '${lunar.day}/${lunar.month}${lunar.isLeapMonth ? "+" : ""}'
        : 'Mùng ${lunar.day} tháng ${lunar.monthName}'
            '${lunar.isLeapMonth ? " (Nhuận)" : ""}';

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm + 2,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppRadius.chip + 2),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showIcon) ...[
            Text(
              '☽',
              style: TextStyle(
                fontSize: compact ? 10 : 12,
                color: color,
              ),
            ),
            const SizedBox(width: 4),
          ],
          Text(
            text,
            style: AppTextStyles.lunarDate(
              fontSize: compact ? 10 : 12,
              isDark: isDark,
            ),
          ),
          if (lunar.isHoliday && lunar.holidayName != null) ...[
            const SizedBox(width: 4),
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.holiday,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Variant inline — chỉ text không có border/background, để nhúng vào câu.
class LunarDateInline extends StatelessWidget {
  const LunarDateInline({
    super.key,
    required this.lunar,
    this.fontSize = 12,
  });

  final LunarDate lunar;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Text(
      '☽ ${lunar.day}/${lunar.month}${lunar.isLeapMonth ? "+" : ""}',
      style: AppTextStyles.lunarDate(fontSize: fontSize, isDark: isDark),
    );
  }
}
