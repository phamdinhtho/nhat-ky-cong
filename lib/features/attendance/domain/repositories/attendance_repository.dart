import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failure.dart';
import '../entities/attendance.dart';

abstract interface class AttendanceRepository {
  Future<Either<Failure, List<Attendance>>> getAll({DateTime? date});
  Future<Either<Failure, Attendance?>> getTodayActive();
  Future<Either<Failure, Attendance>> checkIn({String? note, String? projectTag});
  Future<Either<Failure, Attendance>> checkOut(String attendanceId, {String? note});
  Future<Either<Failure, Attendance>> update(Attendance attendance);
  Future<Either<Failure, Unit>> delete(String id);
}
