// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appointment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AppointmentModelImpl _$$AppointmentModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AppointmentModelImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      startTime: json['start_time'] as String,
      endTime: json['end_time'] as String?,
      recurrence: json['recurrence'] as String? ?? 'none',
      isLunarDate: json['is_lunar_date'] as bool? ?? false,
      reminderMinutes: (json['reminder_minutes'] as num?)?.toInt(),
      colorHex: json['color_hex'] as String?,
      category: json['category'] as String?,
      participants: (json['participants'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      organizerName: json['organizer_name'] as String?,
    );

Map<String, dynamic> _$$AppointmentModelImplToJson(
        _$AppointmentModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'start_time': instance.startTime,
      'end_time': instance.endTime,
      'recurrence': instance.recurrence,
      'is_lunar_date': instance.isLunarDate,
      'reminder_minutes': instance.reminderMinutes,
      'color_hex': instance.colorHex,
      'category': instance.category,
      'participants': instance.participants,
      'organizer_name': instance.organizerName,
    };
