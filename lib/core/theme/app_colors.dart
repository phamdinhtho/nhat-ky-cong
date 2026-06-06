import 'package:flutter/material.dart';

abstract final class AppColors {
  // Primary - Xanh lá (màu sắc năng suất/công việc)
  static const primary = Color(0xFF1B8A5A);
  static const primaryContainer = Color(0xFFB7EFD4);
  static const onPrimary = Colors.white;

  // Secondary - Xanh dương nhạt
  static const secondary = Color(0xFF0077B6);
  static const secondaryContainer = Color(0xFFCCE7F5);

  // Error
  static const error = Color(0xFFB00020);
  static const errorContainer = Color(0xFFFFDAD6);

  // Neutral
  static const surface = Color(0xFFFAFAFA);
  static const background = Color(0xFFF2F4F5);
  static const onSurface = Color(0xFF1C1B1F);
  static const outline = Color(0xFF79747E);
  static const outlineVariant = Color(0xFFCAC4D0);

  // Status
  static const success = Color(0xFF2D9D6A);
  static const warning = Color(0xFFF5A623);
  static const info = Color(0xFF0077B6);

  // Attendance status
  static const present = Color(0xFF2D9D6A);
  static const late = Color(0xFFF5A623);
  static const absent = Color(0xFFB00020);
  static const halfDay = Color(0xFF9C6ADE);

  // Lunar calendar
  static const lunarRed = Color(0xFFCC0000);
  static const lunarGold = Color(0xFFC9951A);
  static const holiday = Color(0xFFE53935);
  static const auspicious = Color(0xFF388E3C);
}
