import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/repositories/audit_log_repository_impl.dart';
import '../../domain/entities/audit_log.dart';

part 'audit_log_controller.g.dart';

@riverpod
class AuditLogController extends _$AuditLogController {
  @override
  Future<List<AuditLog>> build() async {
    return _load();
  }

  Future<List<AuditLog>> _load() async {
    final result = await ref.read(auditLogRepositoryProvider).getAll();
    return result.fold((f) => throw Exception(f.displayMessage), (d) => d);
  }

  Future<void> filterByAction(AuditAction? action) async {
    state = const AsyncLoading();
    final result = await ref
        .read(auditLogRepositoryProvider)
        .getAll(filterAction: action);
    state = result.fold(
      (f) => AsyncError(Exception(f.displayMessage), StackTrace.current),
      AsyncData.new,
    );
  }

  Future<void> log(AuditLog entry) async {
    await ref.read(auditLogRepositoryProvider).append(entry);
    ref.invalidateSelf();
  }

  Future<void> clearAll() async {
    await ref.read(auditLogRepositoryProvider).clear();
    ref.invalidateSelf();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_load);
  }
}
