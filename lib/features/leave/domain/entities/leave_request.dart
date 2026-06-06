import 'package:freezed_annotation/freezed_annotation.dart';

part 'leave_request.freezed.dart';

enum LeaveType { annual, sick, unpaid, holiday, other }
enum LeaveStatus { pending, approved, rejected }

extension LeaveTypeLabel on LeaveType {
  String get label => switch (this) {
        LeaveType.annual => 'Nghỉ phép năm',
        LeaveType.sick => 'Nghỉ ốm',
        LeaveType.unpaid => 'Nghỉ không lương',
        LeaveType.holiday => 'Nghỉ lễ',
        LeaveType.other => 'Khác',
      };
}

extension LeaveStatusLabel on LeaveStatus {
  String get label => switch (this) {
        LeaveStatus.pending => 'Chờ duyệt',
        LeaveStatus.approved => 'Đã duyệt',
        LeaveStatus.rejected => 'Từ chối',
      };
}

@freezed
class LeaveRequest with _$LeaveRequest {
  const factory LeaveRequest({
    required String id,
    required String userId,
    required DateTime startDate,
    required DateTime endDate,
    required LeaveType type,
    required LeaveStatus status,
    String? reason,
    String? approvedBy,
    DateTime? approvedAt,
  }) = _LeaveRequest;

  const LeaveRequest._();

  int get daysCount {
    int count = 0;
    DateTime d = startDate;
    while (!d.isAfter(endDate)) {
      if (d.weekday != DateTime.saturday && d.weekday != DateTime.sunday) {
        count++;
      }
      d = d.add(const Duration(days: 1));
    }
    return count;
  }

  bool get isPending => status == LeaveStatus.pending;
  bool get isApproved => status == LeaveStatus.approved;
}
