import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/repositories/shift_repository_impl.dart';
import '../../domain/entities/work_shift.dart';

part 'shift_controller.g.dart';

@riverpod
class ShiftController extends _$ShiftController {
  @override
  Future<List<WorkShift>> build() async {
    final result = await ref.read(shiftRepositoryProvider).getAll();
    return result.fold((f) => throw Exception(f.message), (d) => d);
  }

  Future<bool> saveShift(WorkShift shift) async {
    final result = await ref.read(shiftRepositoryProvider).save(shift);
    if (result.isRight()) ref.invalidateSelf();
    return result.isRight();
  }

  Future<bool> deleteShift(String id) async {
    final result = await ref.read(shiftRepositoryProvider).delete(id);
    if (result.isRight()) ref.invalidateSelf();
    return result.isRight();
  }
}
