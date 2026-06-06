import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../attendance/presentation/screens/attendance_screen.dart';
import '../../../calendar/presentation/screens/calendar_screen.dart';
import '../../../stats/presentation/screens/stats_screen.dart';
import '../../../auth/presentation/screens/profile_screen.dart';
import '../../../../core/router/app_router.dart';

part 'home_screen.g.dart';

@riverpod
class HomeTabController extends _$HomeTabController {
  @override
  int build() => 0;

  void setTab(int index) => state = index;
}

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key, this.child});

  final Widget? child;

  static const _tabs = <Widget>[
    AttendanceScreen(),
    CalendarScreen(),
    StatsScreen(),
    ProfileScreen(),
  ];

  // FAB chỉ hiện ở tab Lịch (index 1) để tạo lịch hẹn nhanh
  Widget? _buildFab(BuildContext context, int selectedIndex) {
    if (selectedIndex != 1) return null;
    return FloatingActionButton(
      heroTag: 'fab_new_appointment',
      onPressed: () => context.push(AppRoutes.appointmentNew),
      tooltip: 'Thêm lịch hẹn',
      child: const Icon(Icons.add_rounded),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(homeTabControllerProvider);

    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: _tabs,
      ),
      floatingActionButton: _buildFab(context, selectedIndex),
      bottomNavigationBar: _NavBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (i) =>
            ref.read(homeTabControllerProvider.notifier).setTab(i),
      ),
    );
  }
}

// Tách NavigationBar thành widget riêng để dễ test và đọc
class _NavBar extends StatelessWidget {
  const _NavBar({
    required this.selectedIndex,
    required this.onDestinationSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: selectedIndex,
      onDestinationSelected: onDestinationSelected,
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.schedule_outlined),
          selectedIcon: Icon(Icons.schedule_rounded),
          label: 'Chấm công',
        ),
        NavigationDestination(
          icon: Icon(Icons.calendar_today_outlined),
          selectedIcon: Icon(Icons.today_rounded),
          label: 'Lịch',
        ),
        NavigationDestination(
          icon: Icon(Icons.bar_chart_outlined),
          selectedIcon: Icon(Icons.bar_chart_rounded),
          label: 'Thống kê',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline_rounded),
          selectedIcon: Icon(Icons.person_rounded),
          label: 'Hồ sơ',
        ),
      ],
    );
  }
}
