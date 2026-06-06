// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/appointment.dart';

part 'appointment_model.freezed.dart';
part 'appointment_model.g.dart';

@freezed
class AppointmentModel with _$AppointmentModel {
  const factory AppointmentModel({
    required String id,
    required String title,
    String? description,
    @JsonKey(name: 'start_time') required String startTime,
    @JsonKey(name: 'end_time') String? endTime,
    @Default('none') String recurrence,
    @JsonKey(name: 'is_lunar_date') @Default(false) bool isLunarDate,
    @JsonKey(name: 'reminder_minutes') int? reminderMinutes,
    @JsonKey(name: 'color_hex') String? colorHex,
    String? category,
    @Default([]) List<String> participants,
    @JsonKey(name: 'organizer_name') String? organizerName,
  }) = _AppointmentModel;

  factory AppointmentModel.fromJson(Map<String, dynamic> json) =>
      _$AppointmentModelFromJson(json);
}

extension AppointmentModelMapper on AppointmentModel {
  Appointment toDomain() => Appointment(
        id: id,
        title: title,
        description: description,
        startTime: DateTime.parse(startTime),
        endTime: endTime != null ? DateTime.parse(endTime!) : null,
        recurrence: RecurrenceType.values.byName(recurrence),
        isLunarDate: isLunarDate,
        reminderMinutes: reminderMinutes,
        colorHex: colorHex,
        category: category,
        participants: participants,
        organizerName: organizerName,
      );
}

extension AppointmentToModel on Appointment {
  AppointmentModel toModel() => AppointmentModel(
        id: id,
        title: title,
        description: description,
        startTime: startTime.toIso8601String(),
        endTime: endTime?.toIso8601String(),
        recurrence: recurrence.name,
        isLunarDate: isLunarDate,
        reminderMinutes: reminderMinutes,
        colorHex: colorHex,
        category: category,
        participants: participants,
        organizerName: organizerName,
      );
}
