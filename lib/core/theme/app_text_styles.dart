import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Custom text styles ngoài M3 scale — dùng cho các trường hợp đặc biệt.
/// Với text thông thường, ưu tiên dùng Theme.of(context).textTheme.
abstract final class AppTextStyles {
  // ── Timer / Hero Numbers (monospace digits cho đồng hồ chấm công) ────────
  static TextStyle timerDisplay({
    double fontSize = 48,
    Color? color,
    bool isDark = false,
  }) =>
      GoogleFonts.beVietnamPro(
        fontSize: fontSize,
        fontWeight: FontWeight.w700,
        height: 1.1,
        letterSpacing: -1,
        fontFeatures: const [FontFeature.tabularFigures()],
        color: color ?? (isDark ? AppColors.darkOnSurface : AppColors.onSurface),
      );

  // ── Lunar Date — hiển thị ngày âm với màu Amber ──────────────────────────
  static TextStyle lunarDate({
    double fontSize = 12,
    bool isDark = false,
  }) =>
      GoogleFonts.beVietnamPro(
        fontSize: fontSize,
        fontWeight: FontWeight.w500,
        height: 1.4,
        color: isDark ? AppColors.secondaryLight : AppColors.lunarGold,
      );

  // ── Stat Number — số lớn trong stat cards ────────────────────────────────
  static TextStyle statHero({
    double fontSize = 32,
    Color? color,
    bool isDark = false,
  }) =>
      GoogleFonts.beVietnamPro(
        fontSize: fontSize,
        fontWeight: FontWeight.w700,
        height: 1.1,
        letterSpacing: -0.5,
        fontFeatures: const [FontFeature.tabularFigures()],
        color: color ?? (isDark ? AppColors.darkOnSurface : AppColors.onSurface),
      );

  // ── Attendance Status Chip label ──────────────────────────────────────────
  static TextStyle statusLabel({double fontSize = 11}) =>
      GoogleFonts.beVietnamPro(
        fontSize: fontSize,
        fontWeight: FontWeight.w600,
        height: 1.3,
        letterSpacing: 0.2,
      );

  // ── Section Header ────────────────────────────────────────────────────────
  static TextStyle sectionTitle({
    double fontSize = 13,
    bool isDark = false,
  }) =>
      GoogleFonts.beVietnamPro(
        fontSize: fontSize,
        fontWeight: FontWeight.w600,
        height: 1.4,
        letterSpacing: 0.4,
        color: isDark
            ? AppColors.darkOnSurfaceVariant
            : AppColors.onSurfaceVariant,
      );

  // ── Calendar Day Number ────────────────────────────────────────────────────
  static TextStyle calendarDay({
    double fontSize = 15,
    bool isToday = false,
    bool isSelected = false,
    Color? color,
  }) =>
      GoogleFonts.beVietnamPro(
        fontSize: fontSize,
        fontWeight: isToday || isSelected ? FontWeight.w700 : FontWeight.w500,
        height: 1.2,
        color: color,
      );
}
