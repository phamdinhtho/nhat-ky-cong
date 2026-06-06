import 'package:freezed_annotation/freezed_annotation.dart';

part 'attendance.freezed.dart';

enum AttendanceStatus { present, late, absent, halfDay }

extension AttendanceStatusLabel on AttendanceStatus {
  String get label => switch (this) {
        AttendanceStatus.present => 'Đúng giờ',
        AttendanceStatus.late => 'Đi trễ',
        AttendanceStatus.absent => 'Vắng mặt',
        AttendanceStatus.halfDay => 'Nửa ngày',
      };
}

@freezed
class Attendance with _$Attendance {
  const factory Attendance({
    required String id,
    required DateTime checkInTime,
    DateTime? checkOutTime,
    required AttendanceStatus status,
    String? note,
    String? projectTag,
  }) = _Attendance;

  const Attendance._();

  Duration get workingDuration {
    if (checkOutTime == null) return DateTime.now().difference(checkInTime);
    return checkOutTime!.difference(checkInTime);
  }

  bool get isCheckedOut => checkOutTime != null;
}
