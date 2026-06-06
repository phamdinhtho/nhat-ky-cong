// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/attendance.dart';

part 'attendance_model.freezed.dart';
part 'attendance_model.g.dart';

@freezed
class AttendanceModel with _$AttendanceModel {
  const factory AttendanceModel({
    required String id,
    @JsonKey(name: 'check_in_time') required String checkInTime,
    @JsonKey(name: 'check_out_time') String? checkOutTime,
    required String status,
    String? note,
    @JsonKey(name: 'project_tag') String? projectTag,
  }) = _AttendanceModel;

  factory AttendanceModel.fromJson(Map<String, dynamic> json) =>
      _$AttendanceModelFromJson(json);
}

extension AttendanceModelMapper on AttendanceModel {
  Attendance toDomain() => Attendance(
        id: id,
        checkInTime: DateTime.parse(checkInTime),
        checkOutTime: checkOutTime != null ? DateTime.parse(checkOutTime!) : null,
        status: AttendanceStatus.values.byName(status),
        note: note,
        projectTag: projectTag,
      );
}

extension AttendanceToDomainModel on Attendance {
  AttendanceModel toModel() => AttendanceModel(
        id: id,
        checkInTime: checkInTime.toIso8601String(),
        checkOutTime: checkOutTime?.toIso8601String(),
        status: status.name,
        note: note,
        projectTag: projectTag,
      );
}
