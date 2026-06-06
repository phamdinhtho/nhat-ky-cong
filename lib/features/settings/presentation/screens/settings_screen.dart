import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/app_settings.dart';
import '../controllers/settings_controller.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(settingsControllerProvider);
    final settings = state.valueOrNull ?? const AppSettings();

    return Scaffold(
      appBar: AppBar(title: const Text('Cài đặt')),
      body: state.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              children: [
                _SectionHeader(title: 'Giao diện'),
                SwitchListTile(
                  secondary: const Icon(Icons.dark_mode_outlined),
                  title: const Text('Chế độ tối'),
                  value: settings.isDarkMode,
                  onChanged: (_) =>
                      ref.read(settingsControllerProvider.notifier).toggleDarkMode(),
                ),
                ListTile(
                  leading: const Icon(Icons.language_outlined),
                  title: const Text('Ngôn ngữ'),
                  trailing: DropdownButton<String>(
                    value: settings.locale,
                    underline: const SizedBox.shrink(),
                    items: const [
                      DropdownMenuItem(value: 'vi', child: Text('Tiếng Việt')),
                      DropdownMenuItem(value: 'en', child: Text('English')),
                    ],
                    onChanged: (v) {
                      if (v != null) {
                        ref.read(settingsControllerProvider.notifier).setLocale(v);
                      }
                    },
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.access_time_outlined),
                  title: const Text('Định dạng giờ'),
                  trailing: DropdownButton<TimeFormat>(
                    value: settings.timeFormat,
                    underline: const SizedBox.shrink(),
                    items: const [
                      DropdownMenuItem(value: TimeFormat.h24, child: Text('24h')),
                      DropdownMenuItem(value: TimeFormat.h12, child: Text('12h (AM/PM)')),
                    ],
                    onChanged: (_) {},
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.calendar_today_outlined),
                  title: const Text('Ngày bắt đầu tuần'),
                  trailing: DropdownButton<WeekStart>(
                    value: settings.weekStart,
                    underline: const SizedBox.shrink(),
                    items: const [
                      DropdownMenuItem(value: WeekStart.monday, child: Text('Thứ 2')),
                      DropdownMenuItem(value: WeekStart.sunday, child: Text('Chủ nhật')),
                    ],
                    onChanged: (v) {
                      if (v != null) {
                        ref.read(settingsControllerProvider.notifier).setWeekStart(v);
                      }
                    },
                  ),
                ),
                const Divider(),
                _SectionHeader(title: 'Giờ làm việc mặc định'),
                _TimeTile(
                  icon: Icons.login_outlined,
                  label: 'Giờ check-in',
                  time: settings.defaultCheckInTime,
                  onChanged: (t) =>
                      ref.read(settingsControllerProvider.notifier).setCheckInTime(t),
                ),
                _TimeTile(
                  icon: Icons.logout_outlined,
                  label: 'Giờ check-out',
                  time: settings.defaultCheckOutTime,
                  onChanged: (t) =>
                      ref.read(settingsControllerProvider.notifier).setCheckOutTime(t),
                ),
                _HourSliderTile(
                  label: 'Mục tiêu giờ/ngày',
                  value: settings.dailyGoalHours,
                  min: 1,
                  max: 12,
                  onChanged: (v) =>
                      ref.read(settingsControllerProvider.notifier).setDailyGoalHours(v),
                ),
                const Divider(),
                _SectionHeader(title: 'Nhắc nhở'),
                SwitchListTile(
                  secondary: const Icon(Icons.alarm_outlined),
                  title: const Text('Nhắc check-in hàng ngày'),
                  value: settings.reminderCheckIn,
                  onChanged: (v) =>
                      ref.read(settingsControllerProvider.notifier).setReminderCheckIn(v),
                ),
                SwitchListTile(
                  secondary: const Icon(Icons.alarm_off_outlined),
                  title: const Text('Nhắc check-out hàng ngày'),
                  value: settings.reminderCheckOut,
                  onChanged: (v) =>
                      ref.read(settingsControllerProvider.notifier).setReminderCheckOut(v),
                ),
                ListTile(
                  leading: const Icon(Icons.notifications_outlined),
                  title: const Text('Nhắc trước lịch hẹn'),
                  trailing: DropdownButton<int>(
                    value: settings.reminderLeadMinutes,
                    underline: const SizedBox.shrink(),
                    items: const [
                      DropdownMenuItem(value: 5, child: Text('5 phút')),
                      DropdownMenuItem(value: 15, child: Text('15 phút')),
                      DropdownMenuItem(value: 30, child: Text('30 phút')),
                      DropdownMenuItem(value: 60, child: Text('1 giờ')),
                    ],
                    onChanged: (v) {
                      if (v != null) {
                        ref
                            .read(settingsControllerProvider.notifier)
                            .setReminderLeadMinutes(v);
                      }
                    },
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
        child: Text(
          title,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: Theme.of(context).colorScheme.primary,
              ),
        ),
      );
}

class _TimeTile extends StatelessWidget {
  const _TimeTile({
    required this.icon,
    required this.label,
    required this.time,
    required this.onChanged,
  });

  final IconData icon;
  final String label;
  final String time;
  final ValueChanged<String> onChanged;

  Future<void> _pick(BuildContext context) async {
    final parts = time.split(':');
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(
        hour: int.parse(parts[0]),
        minute: int.parse(parts[1]),
      ),
      builder: (ctx, child) => MediaQuery(
        data: MediaQuery.of(ctx).copyWith(alwaysUse24HourFormat: true),
        child: child!,
      ),
    );
    if (picked != null) {
      onChanged(
          '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}');
    }
  }

  @override
  Widget build(BuildContext context) => ListTile(
        leading: Icon(icon),
        title: Text(label),
        trailing: Text(time, style: Theme.of(context).textTheme.bodyLarge),
        onTap: () => _pick(context),
      );
}

class _HourSliderTile extends StatelessWidget {
  const _HourSliderTile({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
  });

  final String label;
  final double value;
  final double min;
  final double max;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Row(
              children: [
                const Icon(Icons.flag_outlined, size: 20),
                const SizedBox(width: 16),
                Expanded(child: Text(label)),
                Text(
                  '${value.toStringAsFixed(1)} giờ',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
          Slider(
            value: value,
            min: min,
            max: max,
            divisions: ((max - min) * 2).round(),
            onChanged: onChanged,
          ),
        ],
      );
}
