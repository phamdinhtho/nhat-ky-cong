import 'package:freezed_annotation/freezed_annotation.dart';

part 'audit_log.freezed.dart';

enum AuditAction {
  checkIn,
  checkOut,
  editAttendance,
  createLeave,
  approveLeave,
  rejectLeave,
  createAppointment,
  editAppointment,
  deleteAppointment,
  updateSettings,
  login,
  logout,
}

extension AuditActionLabel on AuditAction {
  String get label => switch (this) {
        AuditAction.checkIn => 'Check-in',
        AuditAction.checkOut => 'Check-out',
        AuditAction.editAttendance => 'Sửa chấm công',
        AuditAction.createLeave => 'Tạo đơn nghỉ',
        AuditAction.approveLeave => 'Duyệt nghỉ phép',
        AuditAction.rejectLeave => 'Từ chối nghỉ phép',
        AuditAction.createAppointment => 'Tạo lịch hẹn',
        AuditAction.editAppointment => 'Sửa lịch hẹn',
        AuditAction.deleteAppointment => 'Xoá lịch hẹn',
        AuditAction.updateSettings => 'Cập nhật cài đặt',
        AuditAction.login => 'Đăng nhập',
        AuditAction.logout => 'Đăng xuất',
      };
}

@freezed
class AuditLog with _$AuditLog {
  const factory AuditLog({
    required String id,
    required AuditAction action,
    required String actorName,
    required String resourceType,
    required String resourceId,
    String? details,
    required DateTime timestamp,
  }) = _AuditLog;
}
