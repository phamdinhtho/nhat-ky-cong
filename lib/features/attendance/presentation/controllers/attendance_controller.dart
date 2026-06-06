import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/repositories/attendance_repository_impl.dart';
import '../../domain/entities/attendance.dart';

part 'attendance_controller.g.dart';

@riverpod
class AttendanceController extends _$AttendanceController {
  @override
  Future<List<Attendance>> build() => _load();

  Future<List<Attendance>> _load({DateTime? date}) async {
    final result = await ref.read(attendanceRepositoryProvider).getAll(date: date);
    return result.fold((f) => throw Exception(f.message), (d) => d);
  }

  Future<void> filterByDate(DateTime date) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _load(date: date));
  }

  Future<bool> checkIn({String? note, String? projectTag}) async {
    final result = await ref.read(attendanceRepositoryProvider).checkIn(
          note: note,
          projectTag: projectTag,
        );
    if (result.isRight()) ref.invalidateSelf();
    return result.isRight();
  }

  Future<bool> checkOut(String id, {String? note}) async {
    final result = await ref.read(attendanceRepositoryProvider).checkOut(id, note: note);
    if (result.isRight()) ref.invalidateSelf();
    return result.isRight();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_load);
  }
}

@riverpod
class TodayAttendanceController extends _$TodayAttendanceController {
  @override
  Future<Attendance?> build() async {
    final result = await ref.read(attendanceRepositoryProvider).getTodayActive();
    return result.fold((_) => null, (a) => a);
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
  }
}
