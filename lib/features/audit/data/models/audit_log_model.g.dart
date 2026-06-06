// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audit_log_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AuditLogModelImpl _$$AuditLogModelImplFromJson(Map<String, dynamic> json) =>
    _$AuditLogModelImpl(
      id: json['id'] as String,
      action: json['action'] as String,
      actorName: json['actor_name'] as String,
      resourceType: json['resource_type'] as String,
      resourceId: json['resource_id'] as String,
      details: json['details'] as String?,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$$AuditLogModelImplToJson(_$AuditLogModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'action': instance.action,
      'actor_name': instance.actorName,
      'resource_type': instance.resourceType,
      'resource_id': instance.resourceId,
      'details': instance.details,
      'timestamp': instance.timestamp.toIso8601String(),
    };
