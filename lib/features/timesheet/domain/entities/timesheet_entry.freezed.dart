// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'timesheet_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$TimesheetEntry {
  String get id => throw _privateConstructorUsedError;
  DateTime get date => throw _privateConstructorUsedError;
  String get projectName => throw _privateConstructorUsedError;
  String? get clientName => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  Duration get duration => throw _privateConstructorUsedError;
  double? get hourlyRate => throw _privateConstructorUsedError;
  bool get isExported => throw _privateConstructorUsedError;

  /// Create a copy of TimesheetEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TimesheetEntryCopyWith<TimesheetEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TimesheetEntryCopyWith<$Res> {
  factory $TimesheetEntryCopyWith(
          TimesheetEntry value, $Res Function(TimesheetEntry) then) =
      _$TimesheetEntryCopyWithImpl<$Res, TimesheetEntry>;
  @useResult
  $Res call(
      {String id,
      DateTime date,
      String projectName,
      String? clientName,
      String? description,
      Duration duration,
      double? hourlyRate,
      bool isExported});
}

/// @nodoc
class _$TimesheetEntryCopyWithImpl<$Res, $Val extends TimesheetEntry>
    implements $TimesheetEntryCopyWith<$Res> {
  _$TimesheetEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TimesheetEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? date = null,
    Object? projectName = null,
    Object? clientName = freezed,
    Object? description = freezed,
    Object? duration = null,
    Object? hourlyRate = freezed,
    Object? isExported = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      projectName: null == projectName
          ? _value.projectName
          : projectName // ignore: cast_nullable_to_non_nullable
              as String,
      clientName: freezed == clientName
          ? _value.clientName
          : clientName // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      duration: null == duration
          ? _value.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as Duration,
      hourlyRate: freezed == hourlyRate
          ? _value.hourlyRate
          : hourlyRate // ignore: cast_nullable_to_non_nullable
              as double?,
      isExported: null == isExported
          ? _value.isExported
          : isExported // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TimesheetEntryImplCopyWith<$Res>
    implements $TimesheetEntryCopyWith<$Res> {
  factory _$$TimesheetEntryImplCopyWith(_$TimesheetEntryImpl value,
          $Res Function(_$TimesheetEntryImpl) then) =
      __$$TimesheetEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      DateTime date,
      String projectName,
      String? clientName,
      String? description,
      Duration duration,
      double? hourlyRate,
      bool isExported});
}

/// @nodoc
class __$$TimesheetEntryImplCopyWithImpl<$Res>
    extends _$TimesheetEntryCopyWithImpl<$Res, _$TimesheetEntryImpl>
    implements _$$TimesheetEntryImplCopyWith<$Res> {
  __$$TimesheetEntryImplCopyWithImpl(
      _$TimesheetEntryImpl _value, $Res Function(_$TimesheetEntryImpl) _then)
      : super(_value, _then);

  /// Create a copy of TimesheetEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? date = null,
    Object? projectName = null,
    Object? clientName = freezed,
    Object? description = freezed,
    Object? duration = null,
    Object? hourlyRate = freezed,
    Object? isExported = null,
  }) {
    return _then(_$TimesheetEntryImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      projectName: null == projectName
          ? _value.projectName
          : projectName // ignore: cast_nullable_to_non_nullable
              as String,
      clientName: freezed == clientName
          ? _value.clientName
          : clientName // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      duration: null == duration
          ? _value.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as Duration,
      hourlyRate: freezed == hourlyRate
          ? _value.hourlyRate
          : hourlyRate // ignore: cast_nullable_to_non_nullable
              as double?,
      isExported: null == isExported
          ? _value.isExported
          : isExported // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$TimesheetEntryImpl extends _TimesheetEntry {
  const _$TimesheetEntryImpl(
      {required this.id,
      required this.date,
      required this.projectName,
      this.clientName,
      this.description,
      required this.duration,
      this.hourlyRate,
      this.isExported = false})
      : super._();

  @override
  final String id;
  @override
  final DateTime date;
  @override
  final String projectName;
  @override
  final String? clientName;
  @override
  final String? description;
  @override
  final Duration duration;
  @override
  final double? hourlyRate;
  @override
  @JsonKey()
  final bool isExported;

  @override
  String toString() {
    return 'TimesheetEntry(id: $id, date: $date, projectName: $projectName, clientName: $clientName, description: $description, duration: $duration, hourlyRate: $hourlyRate, isExported: $isExported)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TimesheetEntryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.projectName, projectName) ||
                other.projectName == projectName) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.hourlyRate, hourlyRate) ||
                other.hourlyRate == hourlyRate) &&
            (identical(other.isExported, isExported) ||
                other.isExported == isExported));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, date, projectName,
      clientName, description, duration, hourlyRate, isExported);

  /// Create a copy of TimesheetEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TimesheetEntryImplCopyWith<_$TimesheetEntryImpl> get copyWith =>
      __$$TimesheetEntryImplCopyWithImpl<_$TimesheetEntryImpl>(
          this, _$identity);
}

abstract class _TimesheetEntry extends TimesheetEntry {
  const factory _TimesheetEntry(
      {required final String id,
      required final DateTime date,
      required final String projectName,
      final String? clientName,
      final String? description,
      required final Duration duration,
      final double? hourlyRate,
      final bool isExported}) = _$TimesheetEntryImpl;
  const _TimesheetEntry._() : super._();

  @override
  String get id;
  @override
  DateTime get date;
  @override
  String get projectName;
  @override
  String? get clientName;
  @override
  String? get description;
  @override
  Duration get duration;
  @override
  double? get hourlyRate;
  @override
  bool get isExported;

  /// Create a copy of TimesheetEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TimesheetEntryImplCopyWith<_$TimesheetEntryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
