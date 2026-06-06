import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/auth/presentation/screens/onboarding_screen.dart';
import '../../features/auth/presentation/screens/account_type_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/attendance/presentation/screens/attendance_history_screen.dart';
import '../../features/appointment/presentation/screens/appointment_form_screen.dart';
import '../../features/leave/presentation/screens/leave_screen.dart';
import '../../features/shift/presentation/screens/shift_screen.dart';
import '../../features/timesheet/presentation/screens/timesheet_screen.dart';
import '../../features/audit/presentation/screens/audit_log_screen.dart';

part 'app_router.g.dart';

abstract final class AppRoutes {
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const accountType = '/account-type';
  static const home = '/home';
  static const attendanceHistory = '/attendance/history';
  static const appointmentNew = '/appointment/new';
  static const appointmentEdit = '/appointment/:id';
  static const leave = '/leave';
  static const shift = '/shift';
  // Phase 3
  static const timesheet = '/timesheet';
  static const auditLog = '/audit-log';
}

@Riverpod(keepAlive: true)
GoRouter appRouter(AppRouterRef ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    debugLogDiagnostics: false,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (_, __) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (_, __) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.accountType,
        builder: (_, __) => const AccountTypeScreen(),
      ),
      ShellRoute(
        builder: (_, __, child) => HomeScreen(child: child),
        routes: [
          GoRoute(
            path: AppRoutes.home,
            builder: (_, __) => const SizedBox.shrink(),
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.attendanceHistory,
        builder: (_, __) => const AttendanceHistoryScreen(),
      ),
      GoRoute(
        path: AppRoutes.appointmentNew,
        builder: (_, __) => const AppointmentFormScreen(),
      ),
      GoRoute(
        path: AppRoutes.appointmentEdit,
        builder: (context, state) => AppointmentFormScreen(
          appointmentId: state.pathParameters['id'],
        ),
      ),
      GoRoute(
        path: AppRoutes.leave,
        builder: (_, __) => const LeaveScreen(),
      ),
      GoRoute(
        path: AppRoutes.shift,
        builder: (_, __) => const ShiftScreen(),
      ),
      GoRoute(
        path: AppRoutes.timesheet,
        builder: (_, __) => const TimesheetScreen(),
      ),
      GoRoute(
        path: AppRoutes.auditLog,
        builder: (_, __) => const AuditLogScreen(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(child: Text('Trang không tồn tại: ${state.error}')),
    ),
  );
}
