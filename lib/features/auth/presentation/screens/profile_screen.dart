// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../../domain/entities/user.dart';
import '../controllers/auth_controller.dart';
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

class _ProfileView extends ConsumerWidget {
  const _ProfileView({required this.user});

  final AppUser user;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListView(
      children: [
        // Avatar + name section
        Container(
          color: colorScheme.primaryContainer.withValues(alpha: 0.3),
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              CircleAvatar(
                radius: 40,
                backgroundColor: colorScheme.primaryContainer,
                child: user.avatarUrl != null
                    ? ClipOval(
                        child: Image.network(
                          user.avatarUrl!,
                          width: 80,
                          height: 80,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) =>
                              _InitialAvatar(name: user.displayName),
                        ),
                      )
                    : _InitialAvatar(name: user.displayName),
              ),
              const SizedBox(height: 12),
              Text(
                user.displayName,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              if (user.email != null)
                Text(
                  user.email!,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                ),
              const SizedBox(height: 8),
              Chip(
                label: Text(
                  user.isAnonymous ? 'Khách (Ẩn danh)' : user.accountType.name,
                  style: TextStyle(fontSize: 12, color: colorScheme.primary),
                ),
                backgroundColor: colorScheme.primaryContainer,
                side: BorderSide.none,
              ),
            ],
          ),
        ),
        const Divider(height: 1),

        // Account type
        ListTile(
          leading: const Icon(Icons.person_outline),
          title: const Text('Loại tài khoản'),
          trailing: Text(
            user.accountType == AccountType.individual ? 'Cá nhân' : 'Tổ chức',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          onTap: () => _showAccountTypeDialog(context, ref, user.accountType),
        ),

        // Timesheet (Phase 3)
        ListTile(
          leading: const Icon(Icons.table_chart_outlined),
          title: const Text('Timesheet'),
          subtitle: const Text('Theo dõi giờ làm theo dự án'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.push(AppRoutes.timesheet),
        ),

        // Audit log (Phase 3)
        ListTile(
          leading: const Icon(Icons.history_outlined),
          title: const Text('Nhật ký hoạt động'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.push(AppRoutes.auditLog),
        ),

        // Settings
        ListTile(
          leading: const Icon(Icons.settings_outlined),
          title: const Text('Cài đặt'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const SettingsScreen()),
          ),
        ),

        if (user.isAnonymous) ...[
          const Divider(),
          ListTile(
            leading: Icon(Icons.upgrade, color: colorScheme.primary),
            title: const Text('Liên kết tài khoản'),
            subtitle: const Text('Đăng nhập Google / Zalo để không mất dữ liệu'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go(AppRoutes.onboarding),
          ),
        ],

        const Divider(),
        ListTile(
          leading: Icon(Icons.logout, color: colorScheme.error),
          title: Text('Đăng xuất', style: TextStyle(color: colorScheme.error)),
          onTap: () => _confirmLogout(context, ref),
        ),
        const SizedBox(height: 32),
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
              child: const Text('Huỷ')),
          FilledButton(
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

class _InitialAvatar extends StatelessWidget {
  const _InitialAvatar({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final initial = name.isNotEmpty ? name[0].toUpperCase() : '?';
    return Text(
      initial,
      style: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: Theme.of(context).colorScheme.primary,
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
            const Icon(Icons.person_off_outlined, size: 64),
            const SizedBox(height: 16),
            const Text('Chưa đăng nhập'),
            const SizedBox(height: 16),
            FilledButton(onPressed: onLogin, child: const Text('Đăng nhập')),
          ],
        ),
      );
}
