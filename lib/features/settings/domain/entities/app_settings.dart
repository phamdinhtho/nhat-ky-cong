import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_settings.freezed.dart';

enum TimeFormat { h24, h12 }
enum WeekStart { monday, sunday }

@freezed
class AppSettings with _$AppSettings {
  const factory AppSettings({
    @Default(false) bool isDarkMode,
    @Default('vi') String locale,
    @Default(TimeFormat.h24) TimeFormat timeFormat,
    @Default(WeekStart.monday) WeekStart weekStart,
    @Default('08:00') String defaultCheckInTime,
    @Default('17:30') String defaultCheckOutTime,
    @Default(true) bool reminderCheckIn,
    @Default(true) bool reminderCheckOut,
    @Default(15) int reminderLeadMinutes,
    @Default(8.0) double dailyGoalHours,
    @Default(40.0) double weeklyGoalHours,
  }) = _AppSettings;

  const AppSettings._();

  DateTime get checkInDateTime {
    final parts = defaultCheckInTime.split(':');
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day,
        int.parse(parts[0]), int.parse(parts[1]));
  }

  DateTime get checkOutDateTime {
    final parts = defaultCheckOutTime.split(':');
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day,
        int.parse(parts[0]), int.parse(parts[1]));
  }
}
