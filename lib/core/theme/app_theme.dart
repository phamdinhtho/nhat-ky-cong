import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

abstract final class AppTheme {
  static ThemeData get light => _build(Brightness.light);
  static ThemeData get dark => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;

    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.seed,
      brightness: brightness,
    ).copyWith(
      primary: isDark ? AppColors.primaryLight : AppColors.primary,
      onPrimary: AppColors.onPrimary,
      primaryContainer: isDark
          ? AppColors.primaryContainerDark
          : AppColors.primaryContainer,
      onPrimaryContainer: isDark
          ? AppColors.primaryContainer
          : AppColors.onPrimaryContainer,
      secondary: isDark ? AppColors.secondaryLight : AppColors.secondary,
      onSecondary: AppColors.onSecondary,
      secondaryContainer: isDark
          ? const Color(0xFF3B2A00)
          : AppColors.secondaryContainer,
      error: isDark ? AppColors.errorLight : AppColors.error,
      onError: AppColors.onError,
      surface: isDark ? AppColors.darkSurface : AppColors.surface,
      onSurface: isDark ? AppColors.darkOnSurface : AppColors.onSurface,
      onSurfaceVariant: isDark
          ? AppColors.darkOnSurfaceVariant
          : AppColors.onSurfaceVariant,
      outline: isDark ? AppColors.darkOutline : AppColors.outline,
      outlineVariant: isDark
          ? AppColors.darkOutlineVariant
          : AppColors.outlineVariant,
      surfaceContainerLowest: isDark ? AppColors.darkBackground : const Color(0xFFF8FAFF),
      surfaceContainerLow: isDark ? AppColors.darkSurface : AppColors.surfaceVariant,
      surfaceContainer: isDark ? AppColors.darkSurfaceVariant : AppColors.surface,
      surfaceContainerHigh: isDark ? AppColors.darkSurfaceHigh : const Color(0xFFEEF2FF),
      surfaceContainerHighest: isDark ? const Color(0xFF2D2D50) : const Color(0xFFE5EDFF),
      scrim: const Color(0xFF000000),
      shadow: isDark ? Colors.transparent : const Color(0xFF000000),
    );

    final baseTextTheme = isDark
        ? ThemeData.dark().textTheme
        : ThemeData.light().textTheme;

    final textTheme = GoogleFonts.beVietnamProTextTheme(baseTextTheme).apply(
      bodyColor: isDark ? AppColors.darkOnSurface : AppColors.onSurface,
      displayColor: isDark ? AppColors.darkOnSurface : AppColors.onSurface,
    );

    // Helper style để reuse trong theme components
    TextStyle font(double size, FontWeight weight, {Color? color}) =>
        GoogleFonts.beVietnamPro(
          fontSize: size,
          fontWeight: weight,
          height: 1.5,
          color: color ??
              (isDark ? AppColors.darkOnSurface : AppColors.onSurface),
        );

    final primary = isDark ? AppColors.primaryLight : AppColors.primary;
    final onSurfaceVariant = isDark
        ? AppColors.darkOnSurfaceVariant
        : AppColors.onSurfaceVariant;

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor:
          isDark ? AppColors.darkBackground : AppColors.background,
      textTheme: textTheme,

      // ── AppBar ──────────────────────────────────────────────────────────
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        backgroundColor: isDark ? AppColors.darkSurface : AppColors.surface,
        foregroundColor:
            isDark ? AppColors.darkOnSurface : AppColors.onSurface,
        surfaceTintColor: Colors.transparent,
        shadowColor: isDark ? Colors.transparent : const Color(0x14000000),
        titleTextStyle: font(20, FontWeight.w600),
        toolbarHeight: 56,
      ),

      // ── Cards ────────────────────────────────────────────────────────────
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: isDark
                ? AppColors.darkOutline
                : AppColors.outlineVariant,
          ),
        ),
        color: isDark ? AppColors.darkSurface : AppColors.surface,
        surfaceTintColor: Colors.transparent,
        shadowColor: isDark ? Colors.transparent : const Color(0x0F000000),
        margin: EdgeInsets.zero,
      ),

      // ── Input fields ─────────────────────────────────────────────────────
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor:
            isDark ? AppColors.darkSurfaceVariant : AppColors.surfaceVariant,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: isDark ? AppColors.darkOutline : AppColors.outline,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: isDark
                ? AppColors.darkOutlineVariant
                : AppColors.outlineVariant,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: isDark ? AppColors.errorLight : AppColors.error,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: isDark ? AppColors.errorLight : AppColors.error,
            width: 1.5,
          ),
        ),
        labelStyle: font(14, FontWeight.w400, color: onSurfaceVariant),
        hintStyle: font(14, FontWeight.w400,
            color: onSurfaceVariant.withValues(alpha: 0.6)),
        errorStyle: font(12, FontWeight.w400,
            color: isDark ? AppColors.errorLight : AppColors.error),
        floatingLabelStyle: font(12, FontWeight.w500, color: primary),
      ),

      // ── Filled Button ─────────────────────────────────────────────────────
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(64, 52),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: font(14, FontWeight.w600),
        ),
      ),

      // ── Outlined Button ───────────────────────────────────────────────────
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(64, 52),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          side: BorderSide(color: primary),
          textStyle: font(14, FontWeight.w600),
        ),
      ),

      // ── Text Button ───────────────────────────────────────────────────────
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(48, 48),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          textStyle: font(14, FontWeight.w500),
        ),
      ),

      // ── Elevated Button ───────────────────────────────────────────────────
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(64, 52),
          elevation: 0,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: font(14, FontWeight.w600),
        ),
      ),

      // ── FAB ──────────────────────────────────────────────────────────────
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        elevation: 0,
        focusElevation: 2,
        hoverElevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        backgroundColor: primary,
        foregroundColor: AppColors.onPrimary,
      ),

      // ── NavigationBar (M3) ───────────────────────────────────────────────
      navigationBarTheme: NavigationBarThemeData(
        height: 72,
        backgroundColor:
            isDark ? AppColors.darkSurface : AppColors.surface,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.transparent,
        elevation: 0,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        indicatorColor: primary.withValues(alpha: 0.12),
        indicatorShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return font(
            11,
            selected ? FontWeight.w600 : FontWeight.w400,
            color: selected ? primary : onSurfaceVariant,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 24,
            color: selected ? primary : onSurfaceVariant,
          );
        }),
        overlayColor: WidgetStateProperty.all(
          primary.withValues(alpha: 0.08),
        ),
      ),

      // ── Chips ─────────────────────────────────────────────────────────────
      chipTheme: ChipThemeData(
        backgroundColor:
            isDark ? AppColors.darkSurfaceVariant : AppColors.surfaceVariant,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(
            color: isDark
                ? AppColors.darkOutlineVariant
                : AppColors.outlineVariant,
          ),
        ),
        labelStyle: font(12, FontWeight.w500),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        side: BorderSide.none,
      ),

      // ── List Tiles ────────────────────────────────────────────────────────
      listTileTheme: ListTileThemeData(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        iconColor: onSurfaceVariant,
        titleTextStyle: font(14, FontWeight.w500),
        subtitleTextStyle: font(12, FontWeight.w400, color: onSurfaceVariant),
      ),

      // ── Divider ───────────────────────────────────────────────────────────
      dividerTheme: DividerThemeData(
        color: isDark ? AppColors.darkOutline : AppColors.outlineVariant,
        thickness: 1,
        space: 1,
      ),

      // ── Dialog ────────────────────────────────────────────────────────────
      dialogTheme: DialogThemeData(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        backgroundColor: isDark ? AppColors.darkSurfaceVariant : AppColors.surface,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: font(20, FontWeight.w600),
        contentTextStyle:
            font(14, FontWeight.w400, color: onSurfaceVariant),
      ),

      // ── Bottom Sheet ──────────────────────────────────────────────────────
      bottomSheetTheme: BottomSheetThemeData(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        showDragHandle: true,
        surfaceTintColor: Colors.transparent,
        backgroundColor:
            isDark ? AppColors.darkSurfaceVariant : AppColors.surface,
        elevation: 0,
        dragHandleColor: isDark
            ? AppColors.darkOutlineVariant
            : AppColors.outlineVariant,
        dragHandleSize: const Size(32, 4),
      ),

      // ── SnackBar ──────────────────────────────────────────────────────────
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: isDark
            ? AppColors.darkSurfaceHigh
            : AppColors.onSurface,
        contentTextStyle: font(
          14,
          FontWeight.w400,
          color: isDark ? AppColors.darkOnSurface : AppColors.surface,
        ),
        elevation: 4,
      ),

      // ── Switch ────────────────────────────────────────────────────────────
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return primary;
          return null;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return primary.withValues(alpha: 0.28);
          }
          return null;
        }),
      ),

      // ── Checkbox ─────────────────────────────────────────────────────────
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return primary;
          return null;
        }),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        side: BorderSide(
          color: isDark ? AppColors.darkOutlineVariant : AppColors.outline,
        ),
      ),

      // ── PopupMenu ─────────────────────────────────────────────────────────
      popupMenuTheme: PopupMenuThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        color: isDark ? AppColors.darkSurfaceVariant : AppColors.surface,
        elevation: 4,
        surfaceTintColor: Colors.transparent,
        textStyle: font(14, FontWeight.w400),
      ),

      // ── Progress Indicator ────────────────────────────────────────────────
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: primary,
        linearTrackColor: primary.withValues(alpha: 0.12),
        circularTrackColor: primary.withValues(alpha: 0.12),
      ),

      // ── Page Transitions ──────────────────────────────────────────────────
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: PredictiveBackPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }
}
