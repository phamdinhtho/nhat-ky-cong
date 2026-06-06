import 'package:intl/intl.dart';

abstract final class AppDateUtils {
  static final _dayFormatter = DateFormat('EEEE, dd/MM/yyyy', 'vi_VN');
  static final _shortDayFormatter = DateFormat('dd/MM/yyyy');
  static final _timeFormatter = DateFormat('HH:mm');
  static final _dateTimeFormatter = DateFormat('dd/MM HH:mm');
  static final _monthYearFormatter = DateFormat('MMMM yyyy', 'vi_VN');
  static final _dayOfWeekFormatter = DateFormat('EEE', 'vi_VN');

  static String formatFullDate(DateTime date) => _dayFormatter.format(date);
  static String formatShortDate(DateTime date) => _shortDayFormatter.format(date);
  static String formatTime(DateTime time) => _timeFormatter.format(time);
  static String formatDateTime(DateTime dt) => _dateTimeFormatter.format(dt);
  static String formatMonthYear(DateTime date) => _monthYearFormatter.format(date);
  static String formatDayOfWeek(DateTime date) => _dayOfWeekFormatter.format(date);

  static String formatDuration(Duration duration) {
    final h = duration.inHours;
    final m = duration.inMinutes.remainder(60);
    final s = duration.inSeconds.remainder(60);
    if (h > 0) {
      return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
    }
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  static String formatHoursMinutes(Duration duration) {
    final h = duration.inHours;
    final m = duration.inMinutes.remainder(60);
    if (h == 0) return '$m phút';
    if (m == 0) return '$h giờ';
    return '$h giờ $m phút';
  }

  static bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  static bool isToday(DateTime date) => isSameDay(date, DateTime.now());

  static DateTime startOfDay(DateTime date) => DateTime(date.year, date.month, date.day);

  static DateTime startOfWeek(DateTime date) {
    final weekday = date.weekday;
    return startOfDay(date.subtract(Duration(days: weekday - 1)));
  }

  static DateTime startOfMonth(DateTime date) => DateTime(date.year, date.month, 1);

  static List<DateTime> daysInMonth(int year, int month) {
    final lastDay = DateTime(year, month + 1, 0).day;
    return List.generate(lastDay, (i) => DateTime(year, month, i + 1));
  }

  static Duration calculateWorkingHours(DateTime? checkIn, DateTime? checkOut) {
    if (checkIn == null) return Duration.zero;
    final end = checkOut ?? DateTime.now();
    return end.difference(checkIn);
  }
}
