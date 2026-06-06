import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../domain/entities/user.dart';
import '../controllers/auth_controller.dart';

class AccountTypeScreen extends ConsumerStatefulWidget {
  const AccountTypeScreen({super.key});

  @override
  ConsumerState<AccountTypeScreen> createState() => _AccountTypeScreenState();
}

class _AccountTypeScreenState extends ConsumerState<AccountTypeScreen> {
  AccountType? _selected;
  bool _isLoading = false;

  Future<void> _confirm() async {
    if (_selected == null) return;
    setState(() => _isLoading = true);
    final ok = await ref.read(authControllerProvider.notifier).setAccountType(_selected!);
    if (!mounted) return;
    setState(() => _isLoading = false);
    if (ok) context.go(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              Text('Bạn sử dụng app\nnhư thế nào?',
                  style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 8),
              Text(
                'Chúng tôi sẽ tùy chỉnh tính năng phù hợp với bạn.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
              const SizedBox(height: 40),
              _TypeCard(
                type: AccountType.individual,
                selected: _selected == AccountType.individual,
                icon: Icons.person_outline,
                title: 'Cá nhân / Freelancer',
                description: 'Theo dõi giờ làm, thu nhập theo dự án và khách hàng',
                onTap: () => setState(() => _selected = AccountType.individual),
              ),
              const SizedBox(height: 16),
              _TypeCard(
                type: AccountType.organization,
                selected: _selected == AccountType.organization,
                icon: Icons.business_outlined,
                title: 'Tổ chức / Doanh nghiệp',
                description: 'Quản lý nhân viên, phân ca, theo dõi chấm công toàn đội',
                onTap: () => setState(() => _selected = AccountType.organization),
              ),
              const Spacer(),
              AppButton(
                label: 'Bắt đầu',
                isLoading: _isLoading,
                onPressed: _selected != null ? _confirm : null,
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}

class _TypeCard extends StatelessWidget {
  const _TypeCard({
    required this.type,
    required this.selected,
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
  });

  final AccountType type;
  final bool selected;
  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? colorScheme.primary : colorScheme.outlineVariant,
            width: selected ? 2 : 1,
          ),
          color: selected ? colorScheme.primaryContainer.withValues(alpha: 0.3) : colorScheme.surface,
        ),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: selected ? colorScheme.primaryContainer : colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: selected ? colorScheme.primary : colorScheme.onSurfaceVariant),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                  ),
                ],
              ),
            ),
            if (selected)
              Icon(Icons.check_circle, color: colorScheme.primary),
          ],
        ),
      ),
    );
  }
}
