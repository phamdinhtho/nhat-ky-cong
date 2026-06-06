import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/error/failure.dart';
import '../../../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../domain/entities/appointment.dart';
import '../../domain/repositories/appointment_repository.dart';
import '../datasources/appointment_local_datasource.dart';
import '../models/appointment_model.dart';

part 'appointment_repository_impl.g.dart';

@riverpod
AppointmentLocalDataSource appointmentLocalDataSource(AppointmentLocalDataSourceRef ref) {
  return AppointmentLocalDataSourceImpl(ref.read(sharedPreferencesProvider));
}

@riverpod
AppointmentRepository appointmentRepository(AppointmentRepositoryRef ref) {
  return AppointmentRepositoryImpl(ref.read(appointmentLocalDataSourceProvider));
}

class AppointmentRepositoryImpl implements AppointmentRepository {
  const AppointmentRepositoryImpl(this._dataSource);

  final AppointmentLocalDataSource _dataSource;

  @override
  Future<Either<Failure, List<Appointment>>> getAll() async {
    try {
      final models = await _dataSource.getAll();
      final list = models.map((m) => m.toDomain()).toList()
        ..sort((a, b) => a.startTime.compareTo(b.startTime));
      return right(list);
    } catch (e) {
      return left(Failure.cache(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Appointment>>> getByDate(DateTime date) async {
    final result = await getAll();
    return result.map((list) => list.where((a) {
          final d = a.startTime;
          return d.year == date.year && d.month == date.month && d.day == date.day;
        }).toList());
  }

  @override
  Future<Either<Failure, Appointment>> getById(String id) async {
    try {
      final all = await _dataSource.getAll();
      final model = all.firstWhere((m) => m.id == id);
      return right(model.toDomain());
    } catch (e) {
      return left(Failure.notFound(message: 'Không tìm thấy lịch hẹn'));
    }
  }

  @override
  Future<Either<Failure, Appointment>> create(Appointment appointment) async {
    try {
      await _dataSource.save(appointment.toModel());
      return right(appointment);
    } catch (e) {
      return left(Failure.cache(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, Appointment>> update(Appointment appointment) async {
    try {
      await _dataSource.update(appointment.toModel());
      return right(appointment);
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
