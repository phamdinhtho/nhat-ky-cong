import 'package:flutter/material.dart';

abstract final class AppColors {
  // ── Seed (drives M3 tonal palette generation) ───────────────────────────
  static const seed = Color(0xFF4F46E5); // Indigo-600

  // ── Brand Primary — Indigo ───────────────────────────────────────────────
  static const primary = Color(0xFF4F46E5);          // Indigo-600
  static const primaryLight = Color(0xFF818CF8);     // Indigo-400  (dark mode)
  static const primaryContainer = Color(0xFFE0E7FF); // Indigo-100
  static const primaryContainerDark = Color(0xFF312E81); // Indigo-900 (dark mode)
  static const onPrimary = Color(0xFFFFFFFF);
  static const onPrimaryContainer = Color(0xFF1E1B4B); // Indigo-950

  // ── Brand Accent — Amber (lịch âm dương) ────────────────────────────────
  static const secondary = Color(0xFFF59E0B);          // Amber-500
  static const secondaryLight = Color(0xFFFCD34D);     // Amber-300  (dark mode)
  static const secondaryContainer = Color(0xFFFEF3C7); // Amber-100
  static const onSecondary = Color(0xFF1C1400);
  static const onSecondaryContainer = Color(0xFF3B2A00);

  // ── Semantic Colors ──────────────────────────────────────────────────────
  static const success = Color(0xFF16A34A);            // Green-600
  static const successLight = Color(0xFF4ADE80);       // Green-400  (dark mode)
  static const successContainer = Color(0xFFDCFCE7);   // Green-100
  static const onSuccess = Color(0xFFFFFFFF);

  static const warning = Color(0xFFF97316);            // Orange-500
  static const warningLight = Color(0xFFFB923C);       // Orange-400 (dark mode)
  static const warningContainer = Color(0xFFFFEDD5);   // Orange-100
  static const onWarning = Color(0xFFFFFFFF);

  static const error = Color(0xFFDC2626);              // Red-600
  static const errorLight = Color(0xFFF87171);         // Red-400    (dark mode)
  static const errorContainer = Color(0xFFFEE2E2);     // Red-100
  static const onError = Color(0xFFFFFFFF);

  static const info = Color(0xFF0EA5E9);               // Sky-500
  static const infoContainer = Color(0xFFE0F2FE);      // Sky-100

  // ── Light Mode Surfaces ──────────────────────────────────────────────────
  static const background = Color(0xFFF4F6FA);         // Slightly cool off-white
  static const surface = Color(0xFFFFFFFF);
  static const surfaceVariant = Color(0xFFF1F4FE);     // Input bg, secondary cards
  static const onSurface = Color(0xFF111827);          // Gray-900
  static const onSurfaceVariant = Color(0xFF6B7280);   // Gray-500
  static const outline = Color(0xFFCBD5E1);            // Slate-300 (borders)
  static const outlineVariant = Color(0xFFE4E8F0);     // Subtle dividers

  // ── Dark Mode Surfaces (AMOLED-safe) ────────────────────────────────────
  static const darkBackground = Color(0xFF0A0A12);     // Near-black with navy tint
  static const darkSurface = Color(0xFF13131F);        // Card level 1
  static const darkSurfaceVariant = Color(0xFF1C1C2E); // Card level 2 / inputs
  static const darkSurfaceHigh = Color(0xFF252540);    // Modals / elevated overlays
  static const darkOnSurface = Color(0xFFF1F5F9);      // Slate-100
  static const darkOnSurfaceVariant = Color(0xFF94A3B8); // Slate-400
  static const darkOutline = Color(0xFF2A2A42);        // Borders
  static const darkOutlineVariant = Color(0xFF363654); // Subtle dividers

  // ── Attendance Status ────────────────────────────────────────────────────
  static const present = Color(0xFF16A34A);   // = success
  static const late = Color(0xFFF97316);      // = warning
  static const absent = Color(0xFFDC2626);    // = error
  static const halfDay = Color(0xFF7C3AED);   // Violet-600

  // ── Lunar Calendar ───────────────────────────────────────────────────────
  static const lunarGold = Color(0xFFF59E0B);  // = secondary (Amber)
  static const lunarRed = Color(0xFFDC2626);
  static const holiday = Color(0xFFDC2626);
  static const auspicious = Color(0xFF16A34A);
  static const solarTerm = Color(0xFF0EA5E9);  // = info
}
