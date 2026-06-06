import 'package:freezed_annotation/freezed_annotation.dart';

part 'work_shift.freezed.dart';

enum ShiftType { morning, afternoon, night, fullDay, custom }

extension ShiftTypeLabel on ShiftType {
  String get label => switch (this) {
        ShiftType.morning => 'Ca sáng',
        ShiftType.afternoon => 'Ca chiều',
        ShiftType.night => 'Ca tối',
        ShiftType.fullDay => 'Cả ngày',
        ShiftType.custom => 'Tùy chỉnh',
      };
}

@freezed
class WorkShift with _$WorkShift {
  const factory WorkShift({
    required String id,
    required String name,
    required ShiftType type,
    required String startTime,
    required String endTime,
    @Default([]) List<int> workdays,
    String? description,
    @Default(false) bool isDefault,
  }) = _WorkShift;

  const WorkShift._();

  static const defaultShifts = [
    WorkShift._defaultMorning,
    WorkShift._defaultAfternoon,
    WorkShift._defaultNight,
    WorkShift._defaultFullDay,
  ];

  static const _defaultMorning = WorkShift(
    id: 'shift_morning',
    name: 'Ca sáng',
    type: ShiftType.morning,
    startTime: '06:00',
    endTime: '14:00',
    workdays: [1, 2, 3, 4, 5],
  );

  static const _defaultAfternoon = WorkShift(
    id: 'shift_afternoon',
    name: 'Ca chiều',
    type: ShiftType.afternoon,
    startTime: '14:00',
    endTime: '22:00',
    workdays: [1, 2, 3, 4, 5],
  );

  static const _defaultNight = WorkShift(
    id: 'shift_night',
    name: 'Ca tối',
    type: ShiftType.night,
    startTime: '22:00',
    endTime: '06:00',
    workdays: [1, 2, 3, 4, 5],
  );

  static const _defaultFullDay = WorkShift(
    id: 'shift_fullday',
    name: 'Cả ngày',
    type: ShiftType.fullDay,
    startTime: '08:00',
    endTime: '17:30',
    workdays: [1, 2, 3, 4, 5],
    isDefault: true,
  );
}
