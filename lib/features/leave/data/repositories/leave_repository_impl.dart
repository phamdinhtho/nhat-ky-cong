import 'dart:convert';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/error/failure.dart';
import '../../../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../domain/entities/leave_request.dart';
import '../models/leave_request_model.dart';

part 'leave_repository_impl.g.dart';

@riverpod
LeaveRepository leaveRepository(LeaveRepositoryRef ref) {
  return LeaveRepository(ref.read(sharedPreferencesProvider));
}

class LeaveRepository {
  const LeaveRepository(this._prefs);

  final dynamic _prefs;
  static const _key = 'leave_requests';

  Future<Either<Failure, List<LeaveRequest>>> getAll() async {
    try {
      final json = _prefs.getString(_key);
      if (json == null) return right([]);
      final list = jsonDecode(json) as List;
      final models = list
          .map((e) => LeaveRequestModel.fromJson(e as Map<String, dynamic>))
          .toList();
      return right(models.map((m) => m.toDomain()).toList()
        ..sort((a, b) => b.startDate.compareTo(a.startDate)));
    } catch (e) {
      return left(Failure.cache(message: e.toString()));
    }
  }

  Future<Either<Failure, LeaveRequest>> create(LeaveRequest request) async {
    try {
      final all = await _loadModels();
      all.add(request.toModel());
      await _saveModels(all);
      return right(request);
    } catch (e) {
      return left(Failure.cache(message: e.toString()));
    }
  }

  Future<Either<Failure, LeaveRequest>> updateStatus(
      String id, LeaveStatus status, String? approvedBy) async {
    try {
      final all = await _loadModels();
      final idx = all.indexWhere((m) => m.id == id);
      if (idx == -1) return left(const Failure.notFound(message: 'Không tìm thấy đơn nghỉ'));
      all[idx] = all[idx].copyWith(
        status: status.name,
        approvedBy: approvedBy,
        approvedAt: DateTime.now(),
      );
      await _saveModels(all);
      return right(all[idx].toDomain());
    } catch (e) {
      return left(Failure.cache(message: e.toString()));
    }
  }

  Future<Either<Failure, Unit>> delete(String id) async {
    try {
      final all = await _loadModels();
      all.removeWhere((m) => m.id == id);
      await _saveModels(all);
      return right(unit);
    } catch (e) {
      return left(Failure.cache(message: e.toString()));
    }
  }

  Future<List<LeaveRequestModel>> _loadModels() async {
    final json = _prefs.getString(_key);
    if (json == null) return [];
    final list = jsonDecode(json) as List;
    return list
        .map((e) => LeaveRequestModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> _saveModels(List<LeaveRequestModel> models) async {
    await _prefs.setString(_key, jsonEncode(models.map((m) => m.toJson()).toList()));
  }
}
