import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';

/// Shimmer skeleton loader — placeholder khi đang load dữ liệu.
///
/// Dùng thay thế [LoadingView] khi biết trước layout nội dung.
class SkeletonLoader extends StatefulWidget {
  const SkeletonLoader({
    super.key,
    required this.child,
  });

  /// Truyền widget layout (container/row/column) với các [SkeletonBox] bên trong.
  final Widget child;

  @override
  State<SkeletonLoader> createState() => _SkeletonLoaderState();
}

class _SkeletonLoaderState extends State<SkeletonLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _SkeletonScope(animation: _animation, child: widget.child);
  }
}

class _SkeletonScope extends InheritedWidget {
  const _SkeletonScope({
    required this.animation,
    required super.child,
  });

  final Animation<double> animation;

  static _SkeletonScope? of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_SkeletonScope>();

  @override
  bool updateShouldNotify(_SkeletonScope old) => false;
}

/// Placeholder box — đặt trong layout để hiển thị skeleton shimmer.
class SkeletonBox extends StatelessWidget {
  const SkeletonBox({
    super.key,
    this.width,
    this.height = 16,
    this.borderRadius,
    this.circular = false,
  });

  const SkeletonBox.circle({
    super.key,
    required double size,
  })  : width = size,
        height = size,
        borderRadius = null,
        circular = true;

  final double? width;
  final double height;
  final BorderRadius? borderRadius;
  final bool circular;

  @override
  Widget build(BuildContext context) {
    final scope = _SkeletonScope.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final baseColor =
        isDark ? AppColors.darkSurfaceHigh : const Color(0xFFE8ECF0);
    final highlightColor =
        isDark ? AppColors.darkSurface : const Color(0xFFF4F6FA);

    return AnimatedBuilder(
      animation: scope?.animation ?? const AlwaysStoppedAnimation(0),
      builder: (_, __) {
        final t = scope?.animation.value ?? 0;
        final color = Color.lerp(baseColor, highlightColor, t)!;

        return Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: color,
            shape: circular ? BoxShape.circle : BoxShape.rectangle,
            borderRadius: circular
                ? null
                : borderRadius ?? BorderRadius.circular(AppRadius.chip),
          ),
        );
      },
    );
  }
}

// ── Preset skeletons ──────────────────────────────────────────────────────────

/// Skeleton cho 1 [TimeEntryCard]
class TimeEntryCardSkeleton extends StatelessWidget {
  const TimeEntryCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SkeletonLoader(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
        decoration: BoxDecoration(
          borderRadius: AppRadius.cardRadius,
          color: isDark ? AppColors.darkSurface : AppColors.surface,
          border: Border.all(
            color: isDark ? AppColors.darkOutline : AppColors.outlineVariant,
          ),
        ),
        child: Row(
          children: [
            const SkeletonBox(width: 4, height: 60),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Expanded(
                          child: SkeletonBox(
                              height: 14,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(4)))),
                      const SizedBox(width: AppSpacing.md),
                      SkeletonBox(
                          width: 60,
                          height: 20,
                          borderRadius: BorderRadius.circular(10)),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  SkeletonBox(
                      width: 180,
                      height: 12,
                      borderRadius: BorderRadius.circular(4)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Skeleton cho 1 [StatCard]
class StatCardSkeleton extends StatelessWidget {
  const StatCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SkeletonLoader(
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
          children: [
            SkeletonBox(width: 80, height: 12, borderRadius: BorderRadius.circular(4)),
            const SizedBox(height: AppSpacing.sm),
            SkeletonBox(width: 120, height: 28, borderRadius: BorderRadius.circular(6)),
            const SizedBox(height: AppSpacing.xs),
            SkeletonBox(width: 100, height: 10, borderRadius: BorderRadius.circular(4)),
          ],
        ),
      ),
    );
  }
}
