// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/timesheet_entry.dart';

part 'timesheet_entry_model.freezed.dart';
part 'timesheet_entry_model.g.dart';

@freezed
class TimesheetEntryModel with _$TimesheetEntryModel {
  const factory TimesheetEntryModel({
    required String id,
    required DateTime date,
    @JsonKey(name: 'project_name') required String projectName,
    @JsonKey(name: 'client_name') String? clientName,
    String? description,
    @JsonKey(name: 'duration_minutes') required int durationMinutes,
    @JsonKey(name: 'hourly_rate') double? hourlyRate,
    @JsonKey(name: 'is_exported', defaultValue: false) required bool isExported,
  }) = _TimesheetEntryModel;

  factory TimesheetEntryModel.fromJson(Map<String, dynamic> json) =>
      _$TimesheetEntryModelFromJson(json);
}

extension TimesheetEntryModelMapper on TimesheetEntryModel {
  TimesheetEntry toDomain() => TimesheetEntry(
        id: id,
        date: date,
        projectName: projectName,
        clientName: clientName,
        description: description,
        duration: Duration(minutes: durationMinutes),
        hourlyRate: hourlyRate,
        isExported: isExported,
      );
}

extension TimesheetEntryDomainMapper on TimesheetEntry {
  TimesheetEntryModel toModel() => TimesheetEntryModel(
        id: id,
        date: date,
        projectName: projectName,
        clientName: clientName,
        description: description,
        durationMinutes: duration.inMinutes,
        hourlyRate: hourlyRate,
        isExported: isExported,
      );
}
