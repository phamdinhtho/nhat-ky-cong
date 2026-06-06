// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timesheet_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$timesheetProjectNamesHash() =>
    r'd7c4ba223133123839bf52032f0bc786ffe932f7';

/// See also [timesheetProjectNames].
@ProviderFor(timesheetProjectNames)
final timesheetProjectNamesProvider =
    AutoDisposeFutureProvider<List<String>>.internal(
  timesheetProjectNames,
  name: r'timesheetProjectNamesProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$timesheetProjectNamesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef TimesheetProjectNamesRef = AutoDisposeFutureProviderRef<List<String>>;
String _$timesheetControllerHash() =>
    r'7fcf1398566d9aa9aeb17f9a486abc79d0bc34f0';

/// See also [TimesheetController].
@ProviderFor(TimesheetController)
final timesheetControllerProvider = AutoDisposeAsyncNotifierProvider<
    TimesheetController, List<TimesheetEntry>>.internal(
  TimesheetController.new,
  name: r'timesheetControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$timesheetControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$TimesheetController = AutoDisposeAsyncNotifier<List<TimesheetEntry>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
