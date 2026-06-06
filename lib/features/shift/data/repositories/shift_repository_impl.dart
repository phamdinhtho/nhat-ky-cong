import 'dart:convert';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/error/failure.dart';
import '../../../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../domain/entities/work_shift.dart';

part 'shift_repository_impl.g.dart';

@riverpod
ShiftRepository shiftRepository(ShiftRepositoryRef ref) {
  return ShiftRepository(ref.read(sharedPreferencesProvider));
}

class ShiftRepository {
  const ShiftRepository(this._prefs);

  final dynamic _prefs;
  static const _key = 'work_shifts';

  Future<Either<Failure, List<WorkShift>>> getAll() async {
    try {
      final json = _prefs.getString(_key);
      if (json == null) return right(WorkShift.defaultShifts.toList());
      final list = jsonDecode(json) as List;
      return right(list.map((e) => _fromMap(e as Map<String, dynamic>)).toList());
    } catch (_) {
      return right(WorkShift.defaultShifts.toList());
    }
  }

  Future<Either<Failure, WorkShift>> save(WorkShift shift) async {
    try {
      final result = await getAll();
      final all = result.fold((_) => <WorkShift>[], (d) => List<WorkShift>.from(d));
      final idx = all.indexWhere((s) => s.id == shift.id);
      if (idx == -1) {
        all.add(shift);
      } else {
        all[idx] = shift;
      }
      await _prefs.setString(_key, jsonEncode(all.map(_toMap).toList()));
      return right(shift);
    } catch (e) {
      return left(Failure.cache(message: e.toString()));
    }
  }

  Future<Either<Failure, Unit>> delete(String id) async {
    try {
      final result = await getAll();
      final all = result.fold((_) => <WorkShift>[], (d) => List<WorkShift>.from(d));
      all.removeWhere((s) => s.id == id);
      await _prefs.setString(_key, jsonEncode(all.map(_toMap).toList()));
      return right(unit);
    } catch (e) {
      return left(Failure.cache(message: e.toString()));
    }
  }

  static WorkShift _fromMap(Map<String, dynamic> m) => WorkShift(
        id: m['id'] as String,
        name: m['name'] as String,
        type: ShiftType.values.byName(m['type'] as String),
        startTime: m['startTime'] as String,
        endTime: m['endTime'] as String,
        workdays: (m['workdays'] as List).cast<int>(),
        description: m['description'] as String?,
        isDefault: m['isDefault'] as bool? ?? false,
      );

  static Map<String, dynamic> _toMap(WorkShift s) => {
        'id': s.id,
        'name': s.name,
        'type': s.type.name,
        'startTime': s.startTime,
        'endTime': s.endTime,
        'workdays': s.workdays,
        'description': s.description,
        'isDefault': s.isDefault,
      };
}
