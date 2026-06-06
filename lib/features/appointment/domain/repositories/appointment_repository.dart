import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failure.dart';
import '../entities/appointment.dart';

abstract interface class AppointmentRepository {
  Future<Either<Failure, List<Appointment>>> getAll();
  Future<Either<Failure, List<Appointment>>> getByDate(DateTime date);
  Future<Either<Failure, Appointment>> getById(String id);
  Future<Either<Failure, Appointment>> create(Appointment appointment);
  Future<Either<Failure, Appointment>> update(Appointment appointment);
  Future<Either<Failure, Unit>> delete(String id);
}
