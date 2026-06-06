# Widgets — nhatky-cong

## Rules chung

1. Widget **khong goi repository** — khong import bat ky gi tu `data/` hay `domain/repositories/`.
2. Widget **khong chua business logic** — logic nam trong Controller/Notifier.
3. Moi shared widget **phai co widget test**.
4. Mau/typography lay tu `Theme.of(context)` hoac `AppColors` / `AppTextStyles` — khong hardcode.
5. `const` constructor o moi noi co the.
6. Tap target toi thieu **48×48 dp** (button height chuan: **52dp**).
7. Spacing dung `AppSpacing.*` — khong hardcode so dp.
8. Border radius dung `AppRadius.*` — khong hardcode so dp.
9. Animation dung `flutter_animate` — khong viet `AnimationController` thu cong tru khi can thiet.

---

## Shared Widget Inventory

### AppButton

```dart
// lib/shared/widgets/app_button.dart

import 'package:flutter/material.dart';

enum AppButtonVariant { primary, secondary, destructive, ghost }

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.isLoading = false,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final bool isLoading;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      height: 48,
      child: switch (variant) {
        AppButtonVariant.primary => FilledButton(
            onPressed: isLoading ? null : onPressed,
            child: _buildChild(context),
          ),
        AppButtonVariant.secondary => OutlinedButton(
            onPressed: isLoading ? null : onPressed,
            child: _buildChild(context),
          ),
        AppButtonVariant.destructive => FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: colorScheme.error,
              foregroundColor: colorScheme.onError,
            ),
            onPressed: isLoading ? null : onPressed,
            child: _buildChild(context),
          ),
        AppButtonVariant.ghost => TextButton(
            onPressed: isLoading ? null : onPressed,
            child: _buildChild(context),
          ),
      },
    );
  }

  Widget _buildChild(BuildContext context) {
    if (isLoading) return const SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2));
    if (icon != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [Icon(icon, size: 18), const SizedBox(width: 8), Text(label)],
      );
    }
    return Text(label);
  }
}
```

---

### AppTextField

```dart
// lib/shared/widgets/app_text_field.dart

import 'package:flutter/material.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.label,
    this.controller,
    this.hint,
    this.errorText,
    this.obscureText = false,
    this.keyboardType,
    this.onChanged,
    this.onSubmitted,
    this.suffix,
    this.readOnly = false,
    this.maxLines = 1,
  });

  final String label;
  final TextEditingController? controller;
  final String? hint;
  final String? errorText;
  final bool obscureText;
  final TextInputType? keyboardType;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final Widget? suffix;
  final bool readOnly;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      readOnly: readOnly,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        errorText: errorText,
        suffixIcon: suffix,
        border: const OutlineInputBorder(),
      ),
    );
  }
}
```

---

### AppDialog

```dart
// lib/shared/widgets/app_dialog.dart

import 'package:flutter/material.dart';
import 'app_button.dart';

class AppDialog extends StatelessWidget {
  const AppDialog({
    super.key,
    required this.title,
    required this.content,
    this.confirmLabel = 'Xác nhận',
    this.cancelLabel = 'Huỷ',
    this.onConfirm,
    this.onCancel,
    this.isDestructive = false,
  });

  final String title;
  final String content;
  final String confirmLabel;
  final String cancelLabel;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;
  final bool isDestructive;

  static Future<bool?> show(
    BuildContext context, {
    required String title,
    required String content,
    String confirmLabel = 'Xác nhận',
    String cancelLabel = 'Huỷ',
    bool isDestructive = false,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (_) => AppDialog(
        title: title,
        content: content,
        confirmLabel: confirmLabel,
        cancelLabel: cancelLabel,
        onConfirm: () => Navigator.of(context).pop(true),
        onCancel: () => Navigator.of(context).pop(false),
        isDestructive: isDestructive,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title),
      content: Text(content),
      actions: [
        AppButton(
          label: cancelLabel,
          variant: AppButtonVariant.ghost,
          onPressed: onCancel ?? () => Navigator.of(context).pop(false),
        ),
        AppButton(
          label: confirmLabel,
          variant:
              isDestructive ? AppButtonVariant.destructive : AppButtonVariant.primary,
          onPressed: onConfirm ?? () => Navigator.of(context).pop(true),
        ),
      ],
    );
  }
}
```

---

### LoadingView

```dart
// lib/shared/widgets/loading_view.dart

import 'package:flutter/material.dart';

class LoadingView extends StatelessWidget {
  const LoadingView({super.key, this.message});

  final String? message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(),
          if (message != null) ...[
            const SizedBox(height: 16),
            Text(
              message!,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}
```

---

### ErrorView

```dart
// lib/shared/widgets/error_view.dart

import 'package:flutter/material.dart';
import 'app_button.dart';

class ErrorView extends StatelessWidget {
  const ErrorView({
    super.key,
    required this.message,
    this.onRetry,
  });

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline,
              size: 48,
              color: Theme.of(context).colorScheme.error,
              semanticLabel: 'Lỗi',
            ),
            const SizedBox(height: 16),
            Text(
              message,
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 24),
              AppButton(label: 'Thử lại', onPressed: onRetry),
            ],
          ],
        ),
      ),
    );
  }
}
```

---

### EmptyView

```dart
// lib/shared/widgets/empty_view.dart

import 'package:flutter/material.dart';
import 'app_button.dart';

class EmptyView extends StatelessWidget {
  const EmptyView({
    super.key,
    required this.message,
    this.icon = Icons.inbox_outlined,
    this.actionLabel,
    this.onAction,
  });

  final String message;
  final IconData icon;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 64,
              color: Theme.of(context).colorScheme.outline,
              semanticLabel: 'Trống',
            ),
            const SizedBox(height: 16),
            Text(
              message,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
              textAlign: TextAlign.center,
            ),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 24),
              AppButton(label: actionLabel!, onPressed: onAction),
            ],
          ],
        ),
      ),
    );
  }
}
```

---

## Theme Usage

```dart
// DUNG — lay tu colorScheme / textTheme / AppSpacing / AppRadius
final cs = Theme.of(context).colorScheme;
final tt = Theme.of(context).textTheme;

Container(color: cs.surface)
Text('Tieu de', style: tt.titleMedium)
Padding(padding: const EdgeInsets.all(AppSpacing.md))
ClipRRect(borderRadius: AppRadius.cardRadius)

// Mau dac biet (lunar, status) — dung AppColors
Text(lunarStr, style: AppTextStyles.lunarDate(isDark: cs.brightness == Brightness.dark))
Container(color: AppColors.present)

// SAI — khong hardcode
Container(color: const Color(0xFF1E1E1E))
Text('...', style: const TextStyle(fontSize: 20, color: Colors.black))
SizedBox(height: 16)  // dung AppSpacing.md thay vi literal
BorderRadius.circular(12)  // dung AppRadius.cardRadius thay vi literal
```

---

## Component Inventory

### Shared widgets (`lib/shared/widgets/`)

| Widget | File | Status | Mô tả |
|---|---|---|---|
| `AppButton` | `app_button.dart` | ✅ Done | Filled / Outlined / Ghost / Destructive, height 52dp |
| `AppTextField` | `app_text_field.dart` | ✅ Done | Input with label, error, suffix |
| `AppDialog` | `app_dialog.dart` | ✅ Done | Confirm dialog với static `show()` |
| `LoadingView` | `loading_view.dart` | ✅ Done | Full-screen loading spinner + optional message |
| `ErrorView` | `error_view.dart` | ✅ Done | Error icon + message + retry |
| `EmptyView` | `empty_view.dart` | ✅ Done | Empty state icon + optional CTA |
| `StatCard` | `stat_card.dart` | ✅ Done | Hero number + label + trend badge, optional `onTap` |
| `TimeEntryCard` | `time_entry_card.dart` | ✅ Done | Left color bar + project + duration + `AttendanceChip` |
| `LunarDateBadge` | `lunar_date_badge.dart` | ✅ Done | Amber badge "☽ Mùng 10 tháng Năm"; `compact` variant |
| `LunarDateInline` | `lunar_date_badge.dart` | ✅ Done | Inline text không border, nhúng vào câu |
| `SectionHeader` | `section_header.dart` | ✅ Done | Title + optional "Xem tất cả" link |
| `AppFilterChip` | `app_chip.dart` | ✅ Done | Multi-select filter chip M3 |
| `AppChoiceChip` | `app_chip.dart` | ✅ Done | Single-select choice chip M3 |
| `AppLabelChip` | `app_chip.dart` | ✅ Done | Read-only label chip, không interaction |
| `SkeletonLoader` | `skeleton_loader.dart` | ✅ Done | InheritedWidget animation scope |
| `SkeletonBox` | `skeleton_loader.dart` | ✅ Done | Placeholder box/circle với shimmer |
| `TimeEntryCardSkeleton` | `skeleton_loader.dart` | ✅ Done | Preset skeleton cho TimeEntryCard |
| `StatCardSkeleton` | `skeleton_loader.dart` | ✅ Done | Preset skeleton cho StatCard |
| `AttendanceChip` | `attendance_chip.dart` | ✅ Done | Status chip present/late/absent/halfDay; `large` variant |

### Feature widgets

| Widget | File | Status | Mô tả |
|---|---|---|---|
| `CheckInButton` | `attendance/presentation/widgets/check_in_button.dart` | ✅ Done | Circle button scale + pulse ring animation |
| `AttendanceSummaryCard` | `attendance/presentation/widgets/attendance_summary_card.dart` | ✅ Done | 2×2 grid stats (hôm nay / tuần / trạng thái / giờ vào) |

---

## Quy tắc Animation (Phase 5)

### Entrance — dùng flutter_animate

```dart
import 'package:flutter_animate/flutter_animate.dart';

// Đơn lẻ: fade + slide
SomeWidget().animate().fadeIn(duration: 250.ms).slideY(begin: 0.04, end: 0)

// Stagger trong ListView
itemBuilder: (_, i) => ItemCard(item)
    .animate(delay: (40 * i.clamp(0, 12)).ms)
    .fadeIn(duration: 220.ms)
    .slideY(begin: 0.05, end: 0, curve: Curves.easeOut)

// Stagger sections trong Column (0 / 80 / 160 / 240ms)
HeroCard().animate().fadeIn(duration: 300.ms).slideY(begin: 0.04, end: 0),
Button().animate(delay: 80.ms).fadeIn(duration: 260.ms).slideY(begin: 0.04, end: 0),
StatsCard().animate(delay: 160.ms).fadeIn(duration: 260.ms).slideY(begin: 0.04, end: 0),
```

### State transition — dùng AnimatedSwitcher

```dart
// Hero card chuyển trạng thái (ví dụ: checked-in / not checked-in)
AnimatedSwitcher(
  duration: const Duration(milliseconds: 380),
  transitionBuilder: (child, animation) => FadeTransition(
    opacity: animation,
    child: ScaleTransition(
      scale: Tween<double>(begin: 0.94, end: 1.0).animate(
        CurvedAnimation(parent: animation, curve: Curves.easeOut),
      ),
      child: child,
    ),
  ),
  child: HeroCard(key: ValueKey(stateKey), ...),
)
// QUAN TRỌNG: child phải có key khác nhau khi state thay đổi
```

### Success feedback — AnimationController + didUpdateWidget

```dart
// Dùng khi cần animation một lần sau action (ví dụ: check-in success pulse ring)
@override
void didUpdateWidget(MyWidget old) {
  super.didUpdateWidget(old);
  if (!old.isSuccess && widget.isSuccess) {
    _pulseCtrl.forward(); // phát 1 lần duy nhất
  }
}
```

### Thời gian chuẩn

| Tên | Duration | Dùng cho |
|---|---|---|
| `kAnimFast` | 150ms | Button feedback, hover |
| `kAnimNormal` | 250ms | Entrance / exit widget |
| `kAnimState` | 380ms | State transition (AnimatedSwitcher) |
| `kAnimSlow` | 600ms | Success celebration, pulse ring |

---

## Tổ chức test widgets

```
test/
└── shared/
    └── widgets/
        ├── app_button_test.dart           ← cần viết
        ├── app_text_field_test.dart       ← cần viết
        ├── app_dialog_test.dart           ← cần viết
        ├── loading_view_test.dart         ← cần viết
        ├── error_view_test.dart           ← cần viết
        ├── empty_view_test.dart           ← cần viết
        ├── stat_card_test.dart            ← cần viết
        ├── time_entry_card_test.dart      ← cần viết
        ├── lunar_date_badge_test.dart     ← cần viết
        ├── attendance_chip_test.dart      ← cần viết
        └── skeleton_loader_test.dart      ← cần viết
```
