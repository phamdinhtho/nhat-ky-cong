import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../attendance/data/repositories/attendance_repository_impl.dart';
import '../../../attendance/domain/entities/attendance.dart';
import '../../../../core/utils/date_utils.dart';

part 'stats_controller.g.dart';
part 'stats_controller.freezed.dart';

@freezed
class StatsData with _$StatsData {
  const factory StatsData({
    required List<Attendance> records,
    required Duration totalDuration,
    required int presentDays,
    required int lateDays,
    required int absentDays,
    @Default([]) List<DailyStats> dailyStats,
  }) = _StatsData;

  const StatsData._();

  double get attendanceRate {
    final total = presentDays + lateDays + absentDays;
    if (total == 0) return 0;
    return (presentDays + lateDays) / total * 100;
  }
}

@freezed
class DailyStats with _$DailyStats {
  const factory DailyStats({
    required DateTime date,
    required Duration duration,
    required AttendanceStatus? status,
  }) = _DailyStats;
}

enum StatsPeriod { week, month, year }

extension StatsPeriodLabel on StatsPeriod {
  String get label => switch (this) {
        StatsPeriod.week => 'Tuần này',
        StatsPeriod.month => 'Tháng này',
        StatsPeriod.year => 'Năm này',
      };
}

@riverpod
class StatsController extends _$StatsController {
  @override
  Future<StatsData> build() async => _load(StatsPeriod.week);

  Future<void> changePeriod(StatsPeriod period) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _load(period));
  }

  Future<StatsData> _load(StatsPeriod period) async {
    final now = DateTime.now();
    final DateTime start;
    final DateTime end;

    switch (period) {
      case StatsPeriod.week:
        start = AppDateUtils.startOfWeek(now);
        end = now;
      case StatsPeriod.month:
        start = AppDateUtils.startOfMonth(now);
        end = now;
      case StatsPeriod.year:
        start = DateTime(now.year, 1, 1);
        end = now;
    }

    final result = await ref.read(attendanceRepositoryProvider).getAll();
    final all = result.fold((_) => <Attendance>[], (d) => d);
    final filtered = all
        .where((a) =>
            !a.checkInTime.isBefore(start) && !a.checkInTime.isAfter(end))
        .toList();

    int present = 0, late = 0, absent = 0;
    Duration total = Duration.zero;

    for (final a in filtered) {
      total += a.workingDuration;
      switch (a.status) {
        case AttendanceStatus.present:
          present++;
        case AttendanceStatus.late:
          late++;
        case AttendanceStatus.absent:
          absent++;
        case AttendanceStatus.halfDay:
          present++;
      }
    }

    final daily = _buildDailyStats(filtered, start, end);

    return StatsData(
      records: filtered,
      totalDuration: total,
      presentDays: present,
      lateDays: late,
      absentDays: absent,
      dailyStats: daily,
    );
  }

  List<DailyStats> _buildDailyStats(
      List<Attendance> records, DateTime start, DateTime end) {
    final result = <DailyStats>[];
    DateTime d = AppDateUtils.startOfDay(start);
    final endDay = AppDateUtils.startOfDay(end);

    while (!d.isAfter(endDay)) {
      final dayRecords =
          records.where((a) => AppDateUtils.isSameDay(a.checkInTime, d)).toList();
      Duration dur = Duration.zero;
      AttendanceStatus? status;
      if (dayRecords.isNotEmpty) {
        for (final r in dayRecords) {
          dur += r.workingDuration;
        }
        status = dayRecords.first.status;
      }
      result.add(DailyStats(date: d, duration: dur, status: status));
      d = d.add(const Duration(days: 1));
    }
    return result;
  }
}
