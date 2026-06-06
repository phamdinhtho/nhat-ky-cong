// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$attendanceControllerHash() =>
    r'4049e48b6dd17fae82b1213c90303822d9c49516';

/// See also [AttendanceController].
@ProviderFor(AttendanceController)
final attendanceControllerProvider = AutoDisposeAsyncNotifierProvider<
    AttendanceController, List<Attendance>>.internal(
  AttendanceController.new,
  name: r'attendanceControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$attendanceControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AttendanceController = AutoDisposeAsyncNotifier<List<Attendance>>;
String _$todayAttendanceControllerHash() =>
    r'b4b08ea59416b13aa1b3563c1fe34a96d6c37a9a';

/// See also [TodayAttendanceController].
@ProviderFor(TodayAttendanceController)
final todayAttendanceControllerProvider = AutoDisposeAsyncNotifierProvider<
    TodayAttendanceController, Attendance?>.internal(
  TodayAttendanceController.new,
  name: r'todayAttendanceControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$todayAttendanceControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$TodayAttendanceController = AutoDisposeAsyncNotifier<Attendance?>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
