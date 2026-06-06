import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/utils/lunar_utils.dart';

part 'calendar_controller.g.dart';

class CalendarState {
  const CalendarState({required this.focusedMonth, required this.selectedDay});

  final DateTime focusedMonth;
  final DateTime selectedDay;

  CalendarState copyWith({DateTime? focusedMonth, DateTime? selectedDay}) {
    return CalendarState(
      focusedMonth: focusedMonth ?? this.focusedMonth,
      selectedDay: selectedDay ?? this.selectedDay,
    );
  }
}

@riverpod
class CalendarController extends _$CalendarController {
  @override
  CalendarState build() {
    final now = DateTime.now();
    return CalendarState(
      focusedMonth: DateTime(now.year, now.month),
      selectedDay: now,
    );
  }

  void selectDay(DateTime day) {
    state = state.copyWith(selectedDay: day);
  }

  void previousMonth() {
    final m = state.focusedMonth;
    state = state.copyWith(focusedMonth: DateTime(m.year, m.month - 1));
  }

  void nextMonth() {
    final m = state.focusedMonth;
    state = state.copyWith(focusedMonth: DateTime(m.year, m.month + 1));
  }

  void goToToday() {
    final now = DateTime.now();
    state = CalendarState(
      focusedMonth: DateTime(now.year, now.month),
      selectedDay: now,
    );
  }

  LunarDate getLunarDate(DateTime date) =>
      convertSolar2Lunar(date.day, date.month, date.year);
}
