// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/user.dart';
import '../controllers/auth_controller.dart';
import '../../../settings/presentation/controllers/settings_controller.dart';
import '../../../settings/presentation/screens/settings_screen.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Hồ sơ')),
      body: authState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => const Center(child: Text('Lỗi tải thông tin')),
        data: (user) => user == null
            ? _UnauthenticatedView(
                onLogin: () => context.go(AppRoutes.onboarding))
            : _ProfileView(user: user),
      ),
    );
  }
}

// ── Profile View ──────────────────────────────────────────────────────────────

class _ProfileView extends ConsumerWidget {
  const _ProfileView({required this.user});

  final AppUser user;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final settings = ref.watch(settingsControllerProvider).valueOrNull;

    return ListView(
      children: [
        // ── Avatar header with gradient ────────────────────────────────────
        _AvatarHeader(user: user, isDark: isDark),

        const SizedBox(height: AppSpacing.sm),

        // ── Section: Tài khoản ─────────────────────────────────────────────
        _SectionLabel(label: 'Tài khoản', isDark: isDark),
        _SettingsTile(
          icon: Icons.person_outline_rounded,
          title: 'Loại tài khoản',
          trailing: Text(
            user.accountType == AccountType.individual ? 'Cá nhân' : 'Tổ chức',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: cs.onSurfaceVariant,
                ),
          ),
          onTap: () => _showAccountTypeDialog(context, ref, user.accountType),
        ),
        if (user.isAnonymous)
          _SettingsTile(
            icon: Icons.link_rounded,
            iconColor: cs.primary,
            title: 'Liên kết tài khoản',
            subtitle: 'Đăng nhập Google / Zalo để không mất dữ liệu',
            onTap: () => context.go(AppRoutes.onboarding),
          ),

        const SizedBox(height: AppSpacing.sm),

        // ── Section: Ứng dụng ──────────────────────────────────────────────
        _SectionLabel(label: 'Ứng dụng', isDark: isDark),
        _SettingsTile(
          icon: Icons.dark_mode_outlined,
          title: 'Chế độ tối',
          trailing: Switch(
            value: settings?.isDarkMode ?? false,
            onChanged: (_) =>
                ref.read(settingsControllerProvider.notifier).toggleDarkMode(),
          ),
        ),
        _SettingsTile(
          icon: Icons.settings_outlined,
          title: 'Cài đặt',
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const SettingsScreen()),
          ),
        ),

        const SizedBox(height: AppSpacing.sm),

        // ── Section: Dữ liệu ───────────────────────────────────────────────
        _SectionLabel(label: 'Dữ liệu & Báo cáo', isDark: isDark),
        _SettingsTile(
          icon: Icons.table_chart_outlined,
          title: 'Timesheet',
          subtitle: 'Theo dõi giờ làm theo dự án',
          onTap: () => context.push(AppRoutes.timesheet),
        ),
        _SettingsTile(
          icon: Icons.history_rounded,
          title: 'Nhật ký hoạt động',
          onTap: () => context.push(AppRoutes.auditLog),
        ),

        const SizedBox(height: AppSpacing.lg),

        // ── Logout button ──────────────────────────────────────────────────
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(double.infinity, 52),
              foregroundColor: cs.error,
              side: BorderSide(color: cs.error.withValues(alpha: 0.5)),
              shape: RoundedRectangleBorder(
                borderRadius: AppRadius.cardRadius,
              ),
            ),
            icon: const Icon(Icons.logout_rounded),
            label: const Text('Đăng xuất'),
            onPressed: () => _confirmLogout(context, ref),
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
      ],
    );
  }

  void _showAccountTypeDialog(
      BuildContext context, WidgetRef ref, AccountType current) {
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Loại tài khoản'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: AccountType.values.map((t) {
            return ListTile(
              title: Text(t == AccountType.individual ? 'Cá nhân' : 'Tổ chức'),
              leading: Radio<AccountType>(
                value: t,
                groupValue: current,
                onChanged: (v) {
                  if (v != null) {
                    ref.read(authControllerProvider.notifier).setAccountType(v);
                    Navigator.of(context).pop();
                  }
                },
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Future<void> _confirmLogout(BuildContext context, WidgetRef ref) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Đăng xuất'),
        content: const Text('Bạn có chắc muốn đăng xuất?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Huỷ'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Đăng xuất'),
          ),
        ],
      ),
    );
    if (ok == true && context.mounted) {
      await ref.read(authControllerProvider.notifier).signOut();
      if (context.mounted) context.go(AppRoutes.onboarding);
    }
  }
}

// ── Avatar header ─────────────────────────────────────────────────────────────

class _AvatarHeader extends StatelessWidget {
  const _AvatarHeader({required this.user, required this.isDark});

  final AppUser user;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.xl,
        AppSpacing.lg,
        AppSpacing.lg,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [const Color(0xFF1E1B4B), const Color(0xFF312E81)]
              : [AppColors.primary, const Color(0xFF3730A3)],
        ),
      ),
      child: Column(
        children: [
          // Avatar
          CircleAvatar(
            radius: 48,
            backgroundColor: Colors.white.withValues(alpha: 0.2),
            child: user.avatarUrl != null
                ? ClipOval(
                    child: Image.network(
                      user.avatarUrl!,
                      width: 96,
                      height: 96,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                          _InitialAvatar(name: user.displayName),
                    ),
                  )
                : _InitialAvatar(name: user.displayName),
          ),
          const SizedBox(height: AppSpacing.md),

          // Name
          Text(
            user.displayName,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: AppSpacing.xs),

          // Email
          if (user.email != null)
            Text(
              user.email!,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.white70,
                  ),
            ),
          const SizedBox(height: AppSpacing.md),

          // Account type chip
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.xs,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(AppRadius.chip),
              border:
                  Border.all(color: Colors.white.withValues(alpha: 0.25)),
            ),
            child: Text(
              user.isAnonymous
                  ? 'Khách (Ẩn danh)'
                  : user.accountType == AccountType.individual
                      ? 'Cá nhân'
                      : 'Tổ chức',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Section label ─────────────────────────────────────────────────────────────

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.label, required this.isDark});

  final String label;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.xs,
      ),
      child: Text(
        label.toUpperCase(),
        style: AppTextStyles.sectionTitle(isDark: isDark),
      ),
    );
  }
}

// ── Settings tile ─────────────────────────────────────────────────────────────

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.iconColor,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final Color? iconColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final effectiveTrailing = trailing ?? (onTap != null
        ? Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant)
        : null);

    return ListTile(
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: (iconColor ?? cs.onSurfaceVariant).withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(AppRadius.chip),
        ),
        child: Icon(
          icon,
          size: 20,
          color: iconColor ?? cs.onSurfaceVariant,
        ),
      ),
      title: Text(title),
      subtitle: subtitle != null ? Text(subtitle!) : null,
      trailing: effectiveTrailing,
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
    );
  }
}

// ── Helpers ───────────────────────────────────────────────────────────────────

class _InitialAvatar extends StatelessWidget {
  const _InitialAvatar({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final initial = name.isNotEmpty ? name[0].toUpperCase() : '?';
    return Text(
      initial,
      style: const TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        color: Colors.white,
      ),
    );
  }
}

class _UnauthenticatedView extends StatelessWidget {
  const _UnauthenticatedView({required this.onLogin});

  final VoidCallback onLogin;

  @override
  Widget build(BuildContext context) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.person_off_outlined,
              size: 64,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Chưa đăng nhập',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppSpacing.md),
            FilledButton(
              onPressed: onLogin,
              child: const Text('Đăng nhập'),
            ),
          ],
        ),
      );
}
