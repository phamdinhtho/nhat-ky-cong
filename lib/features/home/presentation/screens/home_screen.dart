import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../attendance/presentation/screens/attendance_screen.dart';
import '../../../calendar/presentation/screens/calendar_screen.dart';
import '../../../appointment/presentation/screens/appointment_list_screen.dart';
import '../../../stats/presentation/screens/stats_screen.dart';
import '../../../auth/presentation/screens/profile_screen.dart';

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
    AppointmentListScreen(),
    StatsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(homeTabControllerProvider);

    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: _tabs,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (i) =>
            ref.read(homeTabControllerProvider.notifier).setTab(i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.fingerprint_outlined),
            selectedIcon: Icon(Icons.fingerprint),
            label: 'Chấm công',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month),
            label: 'Lịch',
          ),
          NavigationDestination(
            icon: Icon(Icons.event_note_outlined),
            selectedIcon: Icon(Icons.event_note),
            label: 'Lịch hẹn',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart),
            label: 'Thống kê',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Hồ sơ',
          ),
        ],
      ),
    );
  }
}
