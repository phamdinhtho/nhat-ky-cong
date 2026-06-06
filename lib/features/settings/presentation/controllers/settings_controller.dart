import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/repositories/settings_repository_impl.dart';
import '../../domain/entities/app_settings.dart';

part 'settings_controller.g.dart';

@Riverpod(keepAlive: true)
class SettingsController extends _$SettingsController {
  @override
  Future<AppSettings> build() async {
    final result = await ref.read(settingsRepositoryProvider).load();
    return result.fold((_) => const AppSettings(), (s) => s);
  }

  Future<void> _save(AppSettings updated) async {
    state = AsyncData(updated);
    await ref.read(settingsRepositoryProvider).save(updated);
  }

  Future<void> toggleDarkMode() async {
    final s = state.valueOrNull ?? const AppSettings();
    await _save(s.copyWith(isDarkMode: !s.isDarkMode));
  }

  Future<void> setDarkMode(bool value) async {
    final s = state.valueOrNull ?? const AppSettings();
    await _save(s.copyWith(isDarkMode: value));
  }

  Future<void> setLocale(String locale) async {
    final s = state.valueOrNull ?? const AppSettings();
    await _save(s.copyWith(locale: locale));
  }

  Future<void> setCheckInTime(String time) async {
    final s = state.valueOrNull ?? const AppSettings();
    await _save(s.copyWith(defaultCheckInTime: time));
  }

  Future<void> setCheckOutTime(String time) async {
    final s = state.valueOrNull ?? const AppSettings();
    await _save(s.copyWith(defaultCheckOutTime: time));
  }

  Future<void> setReminderCheckIn(bool value) async {
    final s = state.valueOrNull ?? const AppSettings();
    await _save(s.copyWith(reminderCheckIn: value));
  }

  Future<void> setReminderCheckOut(bool value) async {
    final s = state.valueOrNull ?? const AppSettings();
    await _save(s.copyWith(reminderCheckOut: value));
  }

  Future<void> setReminderLeadMinutes(int minutes) async {
    final s = state.valueOrNull ?? const AppSettings();
    await _save(s.copyWith(reminderLeadMinutes: minutes));
  }

  Future<void> setDailyGoalHours(double hours) async {
    final s = state.valueOrNull ?? const AppSettings();
    await _save(s.copyWith(dailyGoalHours: hours));
  }

  Future<void> setWeekStart(WeekStart weekStart) async {
    final s = state.valueOrNull ?? const AppSettings();
    await _save(s.copyWith(weekStart: weekStart));
  }
}
