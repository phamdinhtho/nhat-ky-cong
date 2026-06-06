// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stats_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$StatsData {
  List<Attendance> get records => throw _privateConstructorUsedError;
  Duration get totalDuration => throw _privateConstructorUsedError;
  int get presentDays => throw _privateConstructorUsedError;
  int get lateDays => throw _privateConstructorUsedError;
  int get absentDays => throw _privateConstructorUsedError;
  List<DailyStats> get dailyStats => throw _privateConstructorUsedError;

  /// Create a copy of StatsData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StatsDataCopyWith<StatsData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StatsDataCopyWith<$Res> {
  factory $StatsDataCopyWith(StatsData value, $Res Function(StatsData) then) =
      _$StatsDataCopyWithImpl<$Res, StatsData>;
  @useResult
  $Res call(
      {List<Attendance> records,
      Duration totalDuration,
      int presentDays,
      int lateDays,
      int absentDays,
      List<DailyStats> dailyStats});
}

/// @nodoc
class _$StatsDataCopyWithImpl<$Res, $Val extends StatsData>
    implements $StatsDataCopyWith<$Res> {
  _$StatsDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StatsData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? records = null,
    Object? totalDuration = null,
    Object? presentDays = null,
    Object? lateDays = null,
    Object? absentDays = null,
    Object? dailyStats = null,
  }) {
    return _then(_value.copyWith(
      records: null == records
          ? _value.records
          : records // ignore: cast_nullable_to_non_nullable
              as List<Attendance>,
      totalDuration: null == totalDuration
          ? _value.totalDuration
          : totalDuration // ignore: cast_nullable_to_non_nullable
              as Duration,
      presentDays: null == presentDays
          ? _value.presentDays
          : presentDays // ignore: cast_nullable_to_non_nullable
              as int,
      lateDays: null == lateDays
          ? _value.lateDays
          : lateDays // ignore: cast_nullable_to_non_nullable
              as int,
      absentDays: null == absentDays
          ? _value.absentDays
          : absentDays // ignore: cast_nullable_to_non_nullable
              as int,
      dailyStats: null == dailyStats
          ? _value.dailyStats
          : dailyStats // ignore: cast_nullable_to_non_nullable
              as List<DailyStats>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StatsDataImplCopyWith<$Res>
    implements $StatsDataCopyWith<$Res> {
  factory _$$StatsDataImplCopyWith(
          _$StatsDataImpl value, $Res Function(_$StatsDataImpl) then) =
      __$$StatsDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<Attendance> records,
      Duration totalDuration,
      int presentDays,
      int lateDays,
      int absentDays,
      List<DailyStats> dailyStats});
}

/// @nodoc
class __$$StatsDataImplCopyWithImpl<$Res>
    extends _$StatsDataCopyWithImpl<$Res, _$StatsDataImpl>
    implements _$$StatsDataImplCopyWith<$Res> {
  __$$StatsDataImplCopyWithImpl(
      _$StatsDataImpl _value, $Res Function(_$StatsDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of StatsData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? records = null,
    Object? totalDuration = null,
    Object? presentDays = null,
    Object? lateDays = null,
    Object? absentDays = null,
    Object? dailyStats = null,
  }) {
    return _then(_$StatsDataImpl(
      records: null == records
          ? _value._records
          : records // ignore: cast_nullable_to_non_nullable
              as List<Attendance>,
      totalDuration: null == totalDuration
          ? _value.totalDuration
          : totalDuration // ignore: cast_nullable_to_non_nullable
              as Duration,
      presentDays: null == presentDays
          ? _value.presentDays
          : presentDays // ignore: cast_nullable_to_non_nullable
              as int,
      lateDays: null == lateDays
          ? _value.lateDays
          : lateDays // ignore: cast_nullable_to_non_nullable
              as int,
      absentDays: null == absentDays
          ? _value.absentDays
          : absentDays // ignore: cast_nullable_to_non_nullable
              as int,
      dailyStats: null == dailyStats
          ? _value._dailyStats
          : dailyStats // ignore: cast_nullable_to_non_nullable
              as List<DailyStats>,
    ));
  }
}

/// @nodoc

class _$StatsDataImpl extends _StatsData {
  const _$StatsDataImpl(
      {required final List<Attendance> records,
      required this.totalDuration,
      required this.presentDays,
      required this.lateDays,
      required this.absentDays,
      final List<DailyStats> dailyStats = const []})
      : _records = records,
        _dailyStats = dailyStats,
        super._();

  final List<Attendance> _records;
  @override
  List<Attendance> get records {
    if (_records is EqualUnmodifiableListView) return _records;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_records);
  }

  @override
  final Duration totalDuration;
  @override
  final int presentDays;
  @override
  final int lateDays;
  @override
  final int absentDays;
  final List<DailyStats> _dailyStats;
  @override
  @JsonKey()
  List<DailyStats> get dailyStats {
    if (_dailyStats is EqualUnmodifiableListView) return _dailyStats;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_dailyStats);
  }

  @override
  String toString() {
    return 'StatsData(records: $records, totalDuration: $totalDuration, presentDays: $presentDays, lateDays: $lateDays, absentDays: $absentDays, dailyStats: $dailyStats)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StatsDataImpl &&
            const DeepCollectionEquality().equals(other._records, _records) &&
            (identical(other.totalDuration, totalDuration) ||
                other.totalDuration == totalDuration) &&
            (identical(other.presentDays, presentDays) ||
                other.presentDays == presentDays) &&
            (identical(other.lateDays, lateDays) ||
                other.lateDays == lateDays) &&
            (identical(other.absentDays, absentDays) ||
                other.absentDays == absentDays) &&
            const DeepCollectionEquality()
                .equals(other._dailyStats, _dailyStats));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_records),
      totalDuration,
      presentDays,
      lateDays,
      absentDays,
      const DeepCollectionEquality().hash(_dailyStats));

  /// Create a copy of StatsData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StatsDataImplCopyWith<_$StatsDataImpl> get copyWith =>
      __$$StatsDataImplCopyWithImpl<_$StatsDataImpl>(this, _$identity);
}

abstract class _StatsData extends StatsData {
  const factory _StatsData(
      {required final List<Attendance> records,
      required final Duration totalDuration,
      required final int presentDays,
      required final int lateDays,
      required final int absentDays,
      final List<DailyStats> dailyStats}) = _$StatsDataImpl;
  const _StatsData._() : super._();

  @override
  List<Attendance> get records;
  @override
  Duration get totalDuration;
  @override
  int get presentDays;
  @override
  int get lateDays;
  @override
  int get absentDays;
  @override
  List<DailyStats> get dailyStats;

  /// Create a copy of StatsData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StatsDataImplCopyWith<_$StatsDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$DailyStats {
  DateTime get date => throw _privateConstructorUsedError;
  Duration get duration => throw _privateConstructorUsedError;
  AttendanceStatus? get status => throw _privateConstructorUsedError;

  /// Create a copy of DailyStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DailyStatsCopyWith<DailyStats> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DailyStatsCopyWith<$Res> {
  factory $DailyStatsCopyWith(
          DailyStats value, $Res Function(DailyStats) then) =
      _$DailyStatsCopyWithImpl<$Res, DailyStats>;
  @useResult
  $Res call({DateTime date, Duration duration, AttendanceStatus? status});
}

/// @nodoc
class _$DailyStatsCopyWithImpl<$Res, $Val extends DailyStats>
    implements $DailyStatsCopyWith<$Res> {
  _$DailyStatsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DailyStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? duration = null,
    Object? status = freezed,
  }) {
    return _then(_value.copyWith(
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      duration: null == duration
          ? _value.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as Duration,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as AttendanceStatus?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DailyStatsImplCopyWith<$Res>
    implements $DailyStatsCopyWith<$Res> {
  factory _$$DailyStatsImplCopyWith(
          _$DailyStatsImpl value, $Res Function(_$DailyStatsImpl) then) =
      __$$DailyStatsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DateTime date, Duration duration, AttendanceStatus? status});
}

/// @nodoc
class __$$DailyStatsImplCopyWithImpl<$Res>
    extends _$DailyStatsCopyWithImpl<$Res, _$DailyStatsImpl>
    implements _$$DailyStatsImplCopyWith<$Res> {
  __$$DailyStatsImplCopyWithImpl(
      _$DailyStatsImpl _value, $Res Function(_$DailyStatsImpl) _then)
      : super(_value, _then);

  /// Create a copy of DailyStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? duration = null,
    Object? status = freezed,
  }) {
    return _then(_$DailyStatsImpl(
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      duration: null == duration
          ? _value.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as Duration,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as AttendanceStatus?,
    ));
  }
}

/// @nodoc

class _$DailyStatsImpl implements _DailyStats {
  const _$DailyStatsImpl(
      {required this.date, required this.duration, required this.status});

  @override
  final DateTime date;
  @override
  final Duration duration;
  @override
  final AttendanceStatus? status;

  @override
  String toString() {
    return 'DailyStats(date: $date, duration: $duration, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DailyStatsImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, date, duration, status);

  /// Create a copy of DailyStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DailyStatsImplCopyWith<_$DailyStatsImpl> get copyWith =>
      __$$DailyStatsImplCopyWithImpl<_$DailyStatsImpl>(this, _$identity);
}

abstract class _DailyStats implements DailyStats {
  const factory _DailyStats(
      {required final DateTime date,
      required final Duration duration,
      required final AttendanceStatus? status}) = _$DailyStatsImpl;

  @override
  DateTime get date;
  @override
  Duration get duration;
  @override
  AttendanceStatus? get status;

  /// Create a copy of DailyStats
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DailyStatsImplCopyWith<_$DailyStatsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
