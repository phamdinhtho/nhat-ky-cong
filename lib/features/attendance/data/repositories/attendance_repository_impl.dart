import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/error/failure.dart';
import '../../../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../domain/entities/attendance.dart';
import '../../domain/repositories/attendance_repository.dart';
import '../datasources/attendance_local_datasource.dart';
import '../models/attendance_model.dart';

part 'attendance_repository_impl.g.dart';

@riverpod
AttendanceLocalDataSource attendanceLocalDataSource(AttendanceLocalDataSourceRef ref) {
  return AttendanceLocalDataSourceImpl(ref.read(sharedPreferencesProvider));
}

@riverpod
AttendanceRepository attendanceRepository(AttendanceRepositoryRef ref) {
  return AttendanceRepositoryImpl(ref.read(attendanceLocalDataSourceProvider));
}

class AttendanceRepositoryImpl implements AttendanceRepository {
  const AttendanceRepositoryImpl(this._dataSource);

  final AttendanceLocalDataSource _dataSource;

  @override
  Future<Either<Failure, List<Attendance>>> getAll({DateTime? date}) async {
    try {
      final models = await _dataSource.getAll();
      final entities = models.map((m) => m.toDomain()).toList()
        ..sort((a, b) => b.checkInTime.compareTo(a.checkInTime));

      if (date == null) return right(entities);

      final filtered = entities.where((a) {
        final d = a.checkInTime;
        return d.year == date.year && d.month == date.month && d.day == date.day;
      }).toList();
      return right(filtered);
    } catch (e) {
      return left(Failure.cache(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, Attendance?>> getTodayActive() async {
    final result = await getAll(date: DateTime.now());
    return result.map((list) {
      try {
        return list.firstWhere((a) => a.checkOutTime == null);
      } catch (_) {
        return null;
      }
    });
  }

  @override
  Future<Either<Failure, Attendance>> checkIn({String? note, String? projectTag}) async {
    try {
      final now = DateTime.now();
      final id = now.millisecondsSinceEpoch.toString();
      final workStart = DateTime(now.year, now.month, now.day, 8, 0);
      final status = now.isAfter(workStart.add(const Duration(minutes: 15)))
          ? AttendanceStatus.late
          : AttendanceStatus.present;

      final model = AttendanceModel(
        id: id,
        checkInTime: now.toIso8601String(),
        status: status.name,
        note: note,
        projectTag: projectTag,
      );
      await _dataSource.save(model);
      return right(model.toDomain());
    } catch (e) {
      return left(Failure.cache(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, Attendance>> checkOut(String attendanceId, {String? note}) async {
    try {
      final all = await _dataSource.getAll();
      final existing = all.firstWhere((m) => m.id == attendanceId);
      final updated = AttendanceModel(
        id: existing.id,
        checkInTime: existing.checkInTime,
        checkOutTime: DateTime.now().toIso8601String(),
        status: existing.status,
        note: note ?? existing.note,
        projectTag: existing.projectTag,
      );
      await _dataSource.update(updated);
      return right(updated.toDomain());
    } catch (e) {
      return left(Failure.cache(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, Attendance>> update(Attendance attendance) async {
    try {
      await _dataSource.update(attendance.toModel());
      return right(attendance);
    } catch (e) {
      return left(Failure.cache(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> delete(String id) async {
    try {
      await _dataSource.delete(id);
      return right(unit);
    } catch (e) {
      return left(Failure.cache(message: e.toString()));
    }
  }
}
