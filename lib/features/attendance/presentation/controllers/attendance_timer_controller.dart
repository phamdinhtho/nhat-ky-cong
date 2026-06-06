import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'attendance_timer_controller.g.dart';

@riverpod
class AttendanceTimerController extends _$AttendanceTimerController {
  Timer? _timer;

  @override
  Duration build() => Duration.zero;

  void start(DateTime checkInTime) {
    _timer?.cancel();
    state = DateTime.now().difference(checkInTime);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      state = DateTime.now().difference(checkInTime);
    });
    ref.onDispose(() {
      _timer?.cancel();
    });
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
    state = Duration.zero;
  }
}
