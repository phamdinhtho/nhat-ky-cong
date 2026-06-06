import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/repositories/appointment_repository_impl.dart';
import '../../domain/entities/appointment.dart';

part 'appointment_controller.g.dart';

@riverpod
class AppointmentController extends _$AppointmentController {
  @override
  Future<List<Appointment>> build() async {
    final result = await ref.read(appointmentRepositoryProvider).getAll();
    return result.fold((f) => throw Exception(f.message), (d) => d);
  }

  Future<bool> create(Appointment appointment) async {
    final result = await ref.read(appointmentRepositoryProvider).create(appointment);
    if (result.isRight()) ref.invalidateSelf();
    return result.isRight();
  }

  Future<bool> editAppointment(Appointment appointment) async {
    final result = await ref.read(appointmentRepositoryProvider).update(appointment);
    if (result.isRight()) ref.invalidateSelf();
    return result.isRight();
  }

  Future<bool> delete(String id) async {
    final result = await ref.read(appointmentRepositoryProvider).delete(id);
    if (result.isRight()) ref.invalidateSelf();
    return result.isRight();
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
  }
}
