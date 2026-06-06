// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/audit_log.dart';

part 'audit_log_model.freezed.dart';
part 'audit_log_model.g.dart';

@freezed
class AuditLogModel with _$AuditLogModel {
  const factory AuditLogModel({
    required String id,
    required String action,
    @JsonKey(name: 'actor_name') required String actorName,
    @JsonKey(name: 'resource_type') required String resourceType,
    @JsonKey(name: 'resource_id') required String resourceId,
    String? details,
    required DateTime timestamp,
  }) = _AuditLogModel;

  factory AuditLogModel.fromJson(Map<String, dynamic> json) =>
      _$AuditLogModelFromJson(json);
}

extension AuditLogModelMapper on AuditLogModel {
  AuditLog toDomain() => AuditLog(
        id: id,
        action: AuditAction.values.firstWhere(
          (a) => a.name == action,
          orElse: () => AuditAction.updateSettings,
        ),
        actorName: actorName,
        resourceType: resourceType,
        resourceId: resourceId,
        details: details,
        timestamp: timestamp,
      );
}

extension AuditLogDomainMapper on AuditLog {
  AuditLogModel toModel() => AuditLogModel(
        id: id,
        action: action.name,
        actorName: actorName,
        resourceType: resourceType,
        resourceId: resourceId,
        details: details,
        timestamp: timestamp,
      );
}
