// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AttendanceModelImpl _$$AttendanceModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AttendanceModelImpl(
      id: json['id'] as String,
      checkInTime: json['check_in_time'] as String,
      checkOutTime: json['check_out_time'] as String?,
      status: json['status'] as String,
      note: json['note'] as String?,
      projectTag: json['project_tag'] as String?,
    );

Map<String, dynamic> _$$AttendanceModelImplToJson(
        _$AttendanceModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'check_in_time': instance.checkInTime,
      'check_out_time': instance.checkOutTime,
      'status': instance.status,
      'note': instance.note,
      'project_tag': instance.projectTag,
    };
