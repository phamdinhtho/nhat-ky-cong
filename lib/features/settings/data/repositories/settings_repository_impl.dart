import 'dart:convert';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/error/failure.dart';
import '../../../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../domain/entities/app_settings.dart';

part 'settings_repository_impl.g.dart';

@Riverpod(keepAlive: true)
SettingsRepository settingsRepository(SettingsRepositoryRef ref) {
  return SettingsRepository(ref.read(sharedPreferencesProvider));
}

class SettingsRepository {
  const SettingsRepository(this._prefs);

  final dynamic _prefs;
  static const _key = 'app_settings';

  Future<Either<Failure, AppSettings>> load() async {
    try {
      final json = _prefs.getString(_key);
      if (json == null) return right(const AppSettings());
      final map = jsonDecode(json) as Map<String, dynamic>;
      return right(_fromMap(map));
    } catch (e) {
      return right(const AppSettings());
    }
  }

  Future<Either<Failure, Unit>> save(AppSettings settings) async {
    try {
      await _prefs.setString(_key, jsonEncode(_toMap(settings)));
      return right(unit);
    } catch (e) {
      return left(Failure.cache(message: e.toString()));
    }
  }

  static AppSettings _fromMap(Map<String, dynamic> m) => AppSettings(
        isDarkMode: m['isDarkMode'] as bool? ?? false,
        locale: m['locale'] as String? ?? 'vi',
        timeFormat: TimeFormat.values.byName(m['timeFormat'] as String? ?? 'h24'),
        weekStart: WeekStart.values.byName(m['weekStart'] as String? ?? 'monday'),
        defaultCheckInTime: m['defaultCheckInTime'] as String? ?? '08:00',
        defaultCheckOutTime: m['defaultCheckOutTime'] as String? ?? '17:30',
        reminderCheckIn: m['reminderCheckIn'] as bool? ?? true,
        reminderCheckOut: m['reminderCheckOut'] as bool? ?? true,
        reminderLeadMinutes: m['reminderLeadMinutes'] as int? ?? 15,
        dailyGoalHours: (m['dailyGoalHours'] as num?)?.toDouble() ?? 8.0,
        weeklyGoalHours: (m['weeklyGoalHours'] as num?)?.toDouble() ?? 40.0,
      );

  static Map<String, dynamic> _toMap(AppSettings s) => {
        'isDarkMode': s.isDarkMode,
        'locale': s.locale,
        'timeFormat': s.timeFormat.name,
        'weekStart': s.weekStart.name,
        'defaultCheckInTime': s.defaultCheckInTime,
        'defaultCheckOutTime': s.defaultCheckOutTime,
        'reminderCheckIn': s.reminderCheckIn,
        'reminderCheckOut': s.reminderCheckOut,
        'reminderLeadMinutes': s.reminderLeadMinutes,
        'dailyGoalHours': s.dailyGoalHours,
        'weeklyGoalHours': s.weeklyGoalHours,
      };
}
