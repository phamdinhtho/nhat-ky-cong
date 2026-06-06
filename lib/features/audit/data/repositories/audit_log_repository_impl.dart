import 'dart:convert';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/error/failure.dart';
import '../../../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../domain/entities/audit_log.dart';
import '../models/audit_log_model.dart';

part 'audit_log_repository_impl.g.dart';

@riverpod
AuditLogRepository auditLogRepository(AuditLogRepositoryRef ref) {
  return AuditLogRepository(ref.read(sharedPreferencesProvider));
}

class AuditLogRepository {
  const AuditLogRepository(this._prefs);

  final dynamic _prefs;
  static const _key = 'audit_logs';
  static const _maxEntries = 500;

  Future<Either<Failure, List<AuditLog>>> getAll({
    AuditAction? filterAction,
    DateTime? from,
    DateTime? to,
  }) async {
    try {
      final models = await _loadModels();
      var logs = models.map((m) => m.toDomain()).toList()
        ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
      if (filterAction != null) {
        logs = logs.where((l) => l.action == filterAction).toList();
      }
      if (from != null) {
        logs = logs.where((l) => !l.timestamp.isBefore(from)).toList();
      }
      if (to != null) {
        logs = logs.where((l) => l.timestamp.isBefore(to)).toList();
      }
      return right(logs);
    } catch (e) {
      return left(Failure.cache(message: e.toString()));
    }
  }

  Future<Either<Failure, AuditLog>> append(AuditLog log) async {
    try {
      final models = await _loadModels();
      models.insert(0, log.toModel());
      // Trim to max entries
      if (models.length > _maxEntries) {
        models.removeRange(_maxEntries, models.length);
      }
      await _persist(models);
      return right(log);
    } catch (e) {
      return left(Failure.cache(message: e.toString()));
    }
  }

  Future<Either<Failure, Unit>> clear() async {
    try {
      await _prefs.remove(_key);
      return right(unit);
    } catch (e) {
      return left(Failure.cache(message: e.toString()));
    }
  }

  Future<List<AuditLogModel>> _loadModels() async {
    final json = _prefs.getString(_key);
    if (json == null) return [];
    final list = jsonDecode(json) as List;
    return list
        .map((e) => AuditLogModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> _persist(List<AuditLogModel> models) async {
    await _prefs.setString(
        _key, jsonEncode(models.map((m) => m.toJson()).toList()));
  }
}
