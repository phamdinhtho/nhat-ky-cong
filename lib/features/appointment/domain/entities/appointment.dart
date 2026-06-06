import 'package:freezed_annotation/freezed_annotation.dart';

part 'appointment.freezed.dart';

enum RecurrenceType { none, daily, weekly, monthly, yearly, lunarMonthly }

extension RecurrenceLabel on RecurrenceType {
  String get label => switch (this) {
        RecurrenceType.none => 'Một lần',
        RecurrenceType.daily => 'Hàng ngày',
        RecurrenceType.weekly => 'Hàng tuần',
        RecurrenceType.monthly => 'Hàng tháng',
        RecurrenceType.yearly => 'Hàng năm',
        RecurrenceType.lunarMonthly => 'Âm lịch hàng tháng',
      };
}

@freezed
class Appointment with _$Appointment {
  const factory Appointment({
    required String id,
    required String title,
    String? description,
    required DateTime startTime,
    DateTime? endTime,
    required RecurrenceType recurrence,
    required bool isLunarDate,
    int? reminderMinutes,
    String? colorHex,
    String? category,
    // Phase 3: group appointment
    @Default([]) List<String> participants,
    String? organizerName,
  }) = _Appointment;

  const Appointment._();

  bool get hasReminder => reminderMinutes != null;
  bool get isAllDay => endTime == null;
}
