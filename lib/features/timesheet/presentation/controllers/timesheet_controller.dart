import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/repositories/timesheet_repository_impl.dart';
import '../../domain/entities/timesheet_entry.dart';

part 'timesheet_controller.g.dart';

@riverpod
class TimesheetController extends _$TimesheetController {
  @override
  Future<List<TimesheetEntry>> build() async {
    return _load();
  }

  Future<List<TimesheetEntry>> _load() async {
    final result = await ref.read(timesheetRepositoryProvider).getAll();
    return result.fold((f) => throw Exception(f.displayMessage), (d) => d);
  }

  Future<bool> save(TimesheetEntry entry) async {
    final result = await ref.read(timesheetRepositoryProvider).save(entry);
    return result.fold((f) => false, (_) {
      ref.invalidateSelf();
      return true;
    });
  }

  Future<bool> delete(String id) async {
    final result = await ref.read(timesheetRepositoryProvider).delete(id);
    return result.fold((f) => false, (_) {
      ref.invalidateSelf();
      return true;
    });
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_load);
  }
}

@riverpod
Future<List<String>> timesheetProjectNames(TimesheetProjectNamesRef ref) async {
  final result =
      await ref.read(timesheetRepositoryProvider).getProjectNames();
  return result.fold((_) => [], (names) => names);
}
