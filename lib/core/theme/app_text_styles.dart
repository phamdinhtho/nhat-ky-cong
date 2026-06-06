import 'package:flutter/material.dart';

abstract final class AppTextStyles {
  static const _base = TextStyle(fontFamily: 'Roboto');

  static final displayLarge = _base.copyWith(fontSize: 57, fontWeight: FontWeight.w400);
  static final displayMedium = _base.copyWith(fontSize: 45, fontWeight: FontWeight.w400);
  static final headlineLarge = _base.copyWith(fontSize: 32, fontWeight: FontWeight.w600);
  static final headlineMedium = _base.copyWith(fontSize: 28, fontWeight: FontWeight.w600);
  static final headlineSmall = _base.copyWith(fontSize: 24, fontWeight: FontWeight.w600);
  static final titleLarge = _base.copyWith(fontSize: 22, fontWeight: FontWeight.w500);
  static final titleMedium = _base.copyWith(fontSize: 16, fontWeight: FontWeight.w500, letterSpacing: 0.15);
  static final titleSmall = _base.copyWith(fontSize: 14, fontWeight: FontWeight.w500, letterSpacing: 0.1);
  static final bodyLarge = _base.copyWith(fontSize: 16, fontWeight: FontWeight.w400, letterSpacing: 0.5);
  static final bodyMedium = _base.copyWith(fontSize: 14, fontWeight: FontWeight.w400, letterSpacing: 0.25);
  static final bodySmall = _base.copyWith(fontSize: 12, fontWeight: FontWeight.w400, letterSpacing: 0.4);
  static final labelLarge = _base.copyWith(fontSize: 14, fontWeight: FontWeight.w500, letterSpacing: 1.25);
  static final labelMedium = _base.copyWith(fontSize: 12, fontWeight: FontWeight.w500, letterSpacing: 1.0);
  static final labelSmall = _base.copyWith(fontSize: 11, fontWeight: FontWeight.w500, letterSpacing: 1.5);

  // App-specific
  static final timerDisplay = _base.copyWith(fontSize: 48, fontWeight: FontWeight.w300, letterSpacing: 2);
  static final lunarDate = _base.copyWith(fontSize: 11, fontWeight: FontWeight.w400, letterSpacing: 0.2);
  static final calendarDay = _base.copyWith(fontSize: 16, fontWeight: FontWeight.w500);
  static final calendarLunar = _base.copyWith(fontSize: 10, fontWeight: FontWeight.w400);
}
