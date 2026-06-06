// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timesheet_entry_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TimesheetEntryModelImpl _$$TimesheetEntryModelImplFromJson(
        Map<String, dynamic> json) =>
    _$TimesheetEntryModelImpl(
      id: json['id'] as String,
      date: DateTime.parse(json['date'] as String),
      projectName: json['project_name'] as String,
      clientName: json['client_name'] as String?,
      description: json['description'] as String?,
      durationMinutes: (json['duration_minutes'] as num).toInt(),
      hourlyRate: (json['hourly_rate'] as num?)?.toDouble(),
      isExported: json['is_exported'] as bool? ?? false,
    );

Map<String, dynamic> _$$TimesheetEntryModelImplToJson(
        _$TimesheetEntryModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'date': instance.date.toIso8601String(),
      'project_name': instance.projectName,
      'client_name': instance.clientName,
      'description': instance.description,
      'duration_minutes': instance.durationMinutes,
      'hourly_rate': instance.hourlyRate,
      'is_exported': instance.isExported,
    };
