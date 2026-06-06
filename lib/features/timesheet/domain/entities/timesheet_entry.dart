import 'package:freezed_annotation/freezed_annotation.dart';

part 'timesheet_entry.freezed.dart';

@freezed
class TimesheetEntry with _$TimesheetEntry {
  const factory TimesheetEntry({
    required String id,
    required DateTime date,
    required String projectName,
    String? clientName,
    String? description,
    required Duration duration,
    double? hourlyRate,
    @Default(false) bool isExported,
  }) = _TimesheetEntry;

  const TimesheetEntry._();

  double get earnings =>
      hourlyRate != null ? (duration.inMinutes / 60) * hourlyRate! : 0;
}
