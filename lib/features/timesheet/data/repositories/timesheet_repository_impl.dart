import 'dart:convert';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/error/failure.dart';
import '../../../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../domain/entities/timesheet_entry.dart';
import '../models/timesheet_entry_model.dart';

part 'timesheet_repository_impl.g.dart';

@riverpod
TimesheetRepository timesheetRepository(TimesheetRepositoryRef ref) {
  return TimesheetRepository(ref.read(sharedPreferencesProvider));
}

class TimesheetRepository {
  const TimesheetRepository(this._prefs);

  final dynamic _prefs;
  static const _key = 'timesheet_entries';

  Future<Either<Failure, List<TimesheetEntry>>> getAll() async {
    try {
      final json = _prefs.getString(_key);
      if (json == null) return right([]);
      final list = jsonDecode(json) as List;
      final models = list
          .map((e) => TimesheetEntryModel.fromJson(e as Map<String, dynamic>))
          .toList();
      return right(models.map((m) => m.toDomain()).toList()
        ..sort((a, b) => b.date.compareTo(a.date)));
    } catch (e) {
      return left(Failure.cache(message: e.toString()));
    }
  }

  Future<Either<Failure, List<TimesheetEntry>>> getByWeek(DateTime weekStart) async {
    final all = await getAll();
    return all.map((list) {
      final weekEnd = weekStart.add(const Duration(days: 7));
      return list
          .where((e) =>
              !e.date.isBefore(weekStart) && e.date.isBefore(weekEnd))
          .toList();
    });
  }

  Future<Either<Failure, TimesheetEntry>> save(TimesheetEntry entry) async {
    try {
      final all = await _loadModels();
      final idx = all.indexWhere((m) => m.id == entry.id);
      if (idx >= 0) {
        all[idx] = entry.toModel();
      } else {
        all.add(entry.toModel());
      }
      await _persist(all);
      return right(entry);
    } catch (e) {
      return left(Failure.cache(message: e.toString()));
    }
  }

  Future<Either<Failure, Unit>> delete(String id) async {
    try {
      final all = await _loadModels();
      all.removeWhere((m) => m.id == id);
      await _persist(all);
      return right(unit);
    } catch (e) {
      return left(Failure.cache(message: e.toString()));
    }
  }

  Future<Either<Failure, List<String>>> getProjectNames() async {
    final result = await getAll();
    return result.map(
      (list) => list.map((e) => e.projectName).toSet().toList()..sort(),
    );
  }

  Future<List<TimesheetEntryModel>> _loadModels() async {
    final json = _prefs.getString(_key);
    if (json == null) return [];
    final list = jsonDecode(json) as List;
    return list
        .map((e) => TimesheetEntryModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> _persist(List<TimesheetEntryModel> models) async {
    await _prefs.setString(
        _key, jsonEncode(models.map((m) => m.toJson()).toList()));
  }
}
