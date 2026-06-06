import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../shared/widgets/empty_view.dart';
import '../../../../shared/widgets/error_view.dart';
import '../../../../shared/widgets/loading_view.dart';
import '../controllers/stats_controller.dart';

class StatsScreen extends ConsumerStatefulWidget {
  const StatsScreen({super.key});

  @override
  ConsumerState<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends ConsumerState<StatsScreen> {
  StatsPeriod _period = StatsPeriod.week;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(statsControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Thống kê'),
        actions: [
          SegmentedButton<StatsPeriod>(
            segments: StatsPeriod.values
                .map((p) => ButtonSegment(value: p, label: Text(p.label)))
                .toList(),
            selected: {_period},
            style: const ButtonStyle(
              visualDensity: VisualDensity(horizontal: -4),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            onSelectionChanged: (s) {
              setState(() => _period = s.first);
              ref.read(statsControllerProvider.notifier).changePeriod(s.first);
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: state.when(
        loading: () => const LoadingView(),
        error: (e, _) => ErrorView(
          message: e.toString(),
          onRetry: () =>
              ref.read(statsControllerProvider.notifier).changePeriod(_period),
        ),
        data: (data) => data.records.isEmpty
            ? const EmptyView(
                message: 'Chưa có dữ liệu chấm công\ntrong khoảng thời gian này',
                icon: Icons.bar_chart_outlined,
              )
            : _StatsBody(data: data),
      ),
    );
  }
}

class _StatsBody extends StatelessWidget {
  const _StatsBody({required this.data});

  final StatsData data;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Comparison banner
          if (data.prevTotalDuration != Duration.zero)
            _ComparisonBanner(data: data),
          if (data.prevTotalDuration != Duration.zero)
            const SizedBox(height: 12),
          // Summary cards row
          Row(
            children: [
              _SummaryCard(
                label: 'Tổng giờ làm',
                value: AppDateUtils.formatHoursMinutes(data.totalDuration),
                icon: Icons.schedule,
                color: colorScheme.primary,
              ),
              const SizedBox(width: 12),
              _SummaryCard(
                label: 'Tỉ lệ đi làm',
                value: '${data.attendanceRate.toStringAsFixed(0)}%',
                icon: Icons.trending_up,
                color: AppColors.success,
              ),
            ],
          ).animate().fadeIn(duration: 220.ms).slideY(begin: 0.05, end: 0),
          const SizedBox(height: 12),
          Row(
            children: [
              _SummaryCard(
                label: 'Đúng giờ',
                value: '${data.presentDays} ngày',
                icon: Icons.check_circle_outline,
                color: AppColors.success,
              ),
              const SizedBox(width: 12),
              _SummaryCard(
                label: 'Đi trễ',
                value: '${data.lateDays} ngày',
                icon: Icons.warning_amber_outlined,
                color: AppColors.warning,
              ),
            ],
          ).animate(delay: 60.ms).fadeIn(duration: 220.ms).slideY(begin: 0.05, end: 0),
          const SizedBox(height: 24),

          // Bar chart
          if (data.dailyStats.isNotEmpty) ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Giờ làm theo ngày',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 180,
                      child: _HoursBarChart(stats: data.dailyStats),
                    ),
                  ],
                ),
              ),
            ).animate(delay: 120.ms).fadeIn(duration: 280.ms).slideY(begin: 0.04, end: 0),
            const SizedBox(height: 16),
          ],

          // Attendance breakdown pie
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Phân bổ chấm công',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      SizedBox(
                        width: 120,
                        height: 120,
                        child: _AttendancePieChart(data: data),
                      ),
                      const SizedBox(width: 24),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _Legend(color: AppColors.success, label: 'Đúng giờ', count: data.presentDays),
                            _Legend(color: AppColors.warning, label: 'Đi trễ', count: data.lateDays),
                            _Legend(color: AppColors.error, label: 'Vắng mặt', count: data.absentDays),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ).animate(delay: 180.ms).fadeIn(duration: 280.ms).slideY(begin: 0.04, end: 0),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(height: 8),
              Text(value,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: color,
                      )),
              const SizedBox(height: 2),
              Text(label,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      )),
            ],
          ),
        ),
      ),
    );
  }
}

class _HoursBarChart extends StatelessWidget {
  const _HoursBarChart({required this.stats});

  final List<DailyStats> stats;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final visible = stats.length > 14 ? stats.sublist(stats.length - 14) : stats;

    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: 12,
        barTouchData: BarTouchData(enabled: false),
        titlesData: FlTitlesData(
          show: true,
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (v, meta) {
                final i = v.toInt();
                if (i < 0 || i >= visible.length) return const SizedBox.shrink();
                return Text(
                  '${visible[i].date.day}',
                  style: const TextStyle(fontSize: 10),
                );
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 28,
              interval: 4,
              getTitlesWidget: (v, _) =>
                  Text('${v.toInt()}h', style: const TextStyle(fontSize: 10)),
            ),
          ),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        gridData: const FlGridData(show: false),
        borderData: FlBorderData(show: false),
        barGroups: visible.asMap().entries.map((e) {
          final hours = e.value.duration.inMinutes / 60;
          return BarChartGroupData(
            x: e.key,
            barRods: [
              BarChartRodData(
                toY: hours.clamp(0, 12),
                color: hours >= 8 ? colorScheme.primary : AppColors.warning,
                width: 8,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}

class _AttendancePieChart extends StatelessWidget {
  const _AttendancePieChart({required this.data});

  final StatsData data;

  @override
  Widget build(BuildContext context) {
    final total = data.presentDays + data.lateDays + data.absentDays;
    if (total == 0) return const SizedBox.shrink();

    return PieChart(
      PieChartData(
        sectionsSpace: 2,
        centerSpaceRadius: 30,
        sections: [
          if (data.presentDays > 0)
            PieChartSectionData(
              value: data.presentDays.toDouble(),
              color: AppColors.success,
              title: '',
              radius: 28,
            ),
          if (data.lateDays > 0)
            PieChartSectionData(
              value: data.lateDays.toDouble(),
              color: AppColors.warning,
              title: '',
              radius: 28,
            ),
          if (data.absentDays > 0)
            PieChartSectionData(
              value: data.absentDays.toDouble(),
              color: AppColors.error,
              title: '',
              radius: 28,
            ),
        ],
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.color, required this.label, required this.count});

  final Color color;
  final String label;
  final int count;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Container(width: 12, height: 12, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
            const SizedBox(width: 8),
            Expanded(child: Text(label, style: Theme.of(context).textTheme.bodySmall)),
            Text('$count', style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold)),
          ],
        ),
      );
}

class _ComparisonBanner extends StatelessWidget {
  const _ComparisonBanner({required this.data});

  final StatsData data;

  @override
  Widget build(BuildContext context) {
    final durationDelta = data.durationDelta;
    final attendanceDelta = data.attendanceDelta;
    final isHoursUp = durationDelta.inMinutes >= 0;
    final isAttendanceUp = attendanceDelta >= 0;
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      color: colorScheme.surfaceContainerHighest,
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            Icon(Icons.compare_arrows, size: 18, color: colorScheme.onSurfaceVariant),
            const SizedBox(width: 8),
            Text('So với kỳ trước: ',
                style: Theme.of(context).textTheme.bodySmall),
            const Spacer(),
            _DeltaChip(
              label: AppDateUtils.formatHoursMinutes(
                  durationDelta.isNegative ? -durationDelta : durationDelta),
              isUp: isHoursUp,
            ),
            const SizedBox(width: 8),
            _DeltaChip(
              label: '${attendanceDelta.abs().toStringAsFixed(0)}%',
              isUp: isAttendanceUp,
            ),
          ],
        ),
      ),
    );
  }
}

class _DeltaChip extends StatelessWidget {
  const _DeltaChip({required this.label, required this.isUp});

  final String label;
  final bool isUp;

  @override
  Widget build(BuildContext context) {
    final color = isUp ? AppColors.success : AppColors.error;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(isUp ? Icons.arrow_upward : Icons.arrow_downward,
            size: 12, color: color),
        Text(label,
            style: Theme.of(context)
                .textTheme
                .labelSmall
                ?.copyWith(color: color)),
      ],
    );
  }
}
