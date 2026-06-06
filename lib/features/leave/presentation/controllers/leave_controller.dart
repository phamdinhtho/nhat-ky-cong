import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/repositories/leave_repository_impl.dart';
import '../../domain/entities/leave_request.dart';

part 'leave_controller.g.dart';

@riverpod
class LeaveController extends _$LeaveController {
  @override
  Future<List<LeaveRequest>> build() async {
    final result = await ref.read(leaveRepositoryProvider).getAll();
    return result.fold((f) => throw Exception(f.message), (d) => d);
  }

  Future<bool> submit(LeaveRequest request) async {
    final result = await ref.read(leaveRepositoryProvider).create(request);
    if (result.isRight()) ref.invalidateSelf();
    return result.isRight();
  }

  Future<bool> approve(String id, String approvedBy) async {
    final result = await ref
        .read(leaveRepositoryProvider)
        .updateStatus(id, LeaveStatus.approved, approvedBy);
    if (result.isRight()) ref.invalidateSelf();
    return result.isRight();
  }

  Future<bool> reject(String id) async {
    final result = await ref
        .read(leaveRepositoryProvider)
        .updateStatus(id, LeaveStatus.rejected, null);
    if (result.isRight()) ref.invalidateSelf();
    return result.isRight();
  }

  Future<bool> cancel(String id) async {
    final result = await ref.read(leaveRepositoryProvider).delete(id);
    if (result.isRight()) ref.invalidateSelf();
    return result.isRight();
  }
}
