import 'package:flutter/material.dart';

/// Spacing tokens — 4dp base grid
abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;

  // Convenience EdgeInsets
  static const EdgeInsets pagePadding =
      EdgeInsets.symmetric(horizontal: md, vertical: md);
  static const EdgeInsets cardPadding =
      EdgeInsets.symmetric(horizontal: md, vertical: md);
  static const EdgeInsets listItemPadding =
      EdgeInsets.symmetric(horizontal: md, vertical: sm);
}

/// Border radius tokens
abstract final class AppRadius {
  static const double chip = 6;
  static const double input = 10;
  static const double card = 16;
  static const double cardLarge = 20;
  static const double fab = 16;
  static const double dialog = 28;
  static const double bottomSheet = 28;

  // Convenience BorderRadius
  static final BorderRadius chipRadius =
      BorderRadius.circular(chip);
  static final BorderRadius inputRadius =
      BorderRadius.circular(input);
  static final BorderRadius cardRadius =
      BorderRadius.circular(card);
  static final BorderRadius cardLargeRadius =
      BorderRadius.circular(cardLarge);
  static final BorderRadius dialogRadius =
      BorderRadius.circular(dialog);
  static const BorderRadius bottomSheetRadius = BorderRadius.vertical(
    top: Radius.circular(bottomSheet),
  );
}

/// Shadow tokens
abstract final class AppShadow {
  static const List<BoxShadow> card = [
    BoxShadow(
      color: Color(0x0F000000),
      blurRadius: 8,
      offset: Offset(0, 2),
    ),
    BoxShadow(
      color: Color(0x08000000),
      blurRadius: 1,
      offset: Offset(0, 0),
    ),
  ];

  static const List<BoxShadow> cardElevated = [
    BoxShadow(
      color: Color(0x18000000),
      blurRadius: 16,
      offset: Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> fab = [
    BoxShadow(
      color: Color(0x294F46E5),
      blurRadius: 12,
      offset: Offset(0, 4),
    ),
  ];

  /// Dark mode — dùng tonal elevation thay vì shadow
  static const List<BoxShadow> none = [];
}
