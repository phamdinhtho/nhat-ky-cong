// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/leave_request.dart';

part 'leave_request_model.freezed.dart';
part 'leave_request_model.g.dart';

@freezed
class LeaveRequestModel with _$LeaveRequestModel {
  const factory LeaveRequestModel({
    required String id,
    required String userId,
    @JsonKey(name: 'start_date') required DateTime startDate,
    @JsonKey(name: 'end_date') required DateTime endDate,
    required String type,
    required String status,
    String? reason,
    @JsonKey(name: 'approved_by') String? approvedBy,
    @JsonKey(name: 'approved_at') DateTime? approvedAt,
  }) = _LeaveRequestModel;

  factory LeaveRequestModel.fromJson(Map<String, dynamic> json) =>
      _$LeaveRequestModelFromJson(json);
}

extension LeaveRequestModelMapper on LeaveRequestModel {
  LeaveRequest toDomain() => LeaveRequest(
        id: id,
        userId: userId,
        startDate: startDate,
        endDate: endDate,
        type: LeaveType.values.byName(type),
        status: LeaveStatus.values.byName(status),
        reason: reason,
        approvedBy: approvedBy,
        approvedAt: approvedAt,
      );
}

extension LeaveRequestMapper on LeaveRequest {
  LeaveRequestModel toModel() => LeaveRequestModel(
        id: id,
        userId: userId,
        startDate: startDate,
        endDate: endDate,
        type: type.name,
        status: status.name,
        reason: reason,
        approvedBy: approvedBy,
        approvedAt: approvedAt,
      );
}
