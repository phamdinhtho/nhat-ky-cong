import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/app_button.dart';
import '../controllers/auth_controller.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  bool _isLoading = false;

  Future<void> _signInAnonymously() async {
    setState(() => _isLoading = true);
    final success = await ref.read(authControllerProvider.notifier).signInAnonymously();
    if (!mounted) return;
    setState(() => _isLoading = false);
    if (success) context.go(AppRoutes.accountType);
  }

  void _showComingSoon(BuildContext context, String method) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Đăng nhập $method sẽ có trong phiên bản tiếp theo'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            children: [
              const Spacer(),
              Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  color: AppColors.primaryContainer,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Icon(Icons.work_history_outlined, size: 52, color: AppColors.primary),
              ),
              const SizedBox(height: 24),
              Text('NhậtKý Công', style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 8),
              Text(
                'Chấm công thông minh\nvới âm lịch Việt Nam',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                textAlign: TextAlign.center,
              ),
              const Spacer(),
              // Google Sign-In
              _SocialButton(
                icon: Icons.g_mobiledata_rounded,
                label: 'Tiếp tục với Google',
                onTap: () => _showComingSoon(context, 'Google'),
              ),
              const SizedBox(height: 12),
              // Zalo Sign-In
              _SocialButton(
                icon: Icons.chat_bubble_outline,
                label: 'Tiếp tục với Zalo',
                color: const Color(0xFF0068FF),
                onTap: () => _showComingSoon(context, 'Zalo'),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  const Expanded(child: Divider()),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text('hoặc', style: Theme.of(context).textTheme.bodySmall),
                  ),
                  const Expanded(child: Divider()),
                ],
              ),
              const SizedBox(height: 24),
              AppButton(
                label: 'Dùng thử không cần đăng nhập',
                variant: AppButtonVariant.secondary,
                isLoading: _isLoading,
                onPressed: _signInAnonymously,
              ),
              const SizedBox(height: 16),
              Text(
                'Dữ liệu lưu trên thiết bị. Bạn có thể đồng bộ\nbằng cách đăng nhập sau.',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(double.infinity, 52),
        foregroundColor: color,
      ),
      icon: Icon(icon, size: 24),
      label: Text(label),
    );
  }
}
