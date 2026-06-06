// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'timesheet_entry_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TimesheetEntryModel _$TimesheetEntryModelFromJson(Map<String, dynamic> json) {
  return _TimesheetEntryModel.fromJson(json);
}

/// @nodoc
mixin _$TimesheetEntryModel {
  String get id => throw _privateConstructorUsedError;
  DateTime get date => throw _privateConstructorUsedError;
  @JsonKey(name: 'project_name')
  String get projectName => throw _privateConstructorUsedError;
  @JsonKey(name: 'client_name')
  String? get clientName => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'duration_minutes')
  int get durationMinutes => throw _privateConstructorUsedError;
  @JsonKey(name: 'hourly_rate')
  double? get hourlyRate => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_exported', defaultValue: false)
  bool get isExported => throw _privateConstructorUsedError;

  /// Serializes this TimesheetEntryModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TimesheetEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TimesheetEntryModelCopyWith<TimesheetEntryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TimesheetEntryModelCopyWith<$Res> {
  factory $TimesheetEntryModelCopyWith(
          TimesheetEntryModel value, $Res Function(TimesheetEntryModel) then) =
      _$TimesheetEntryModelCopyWithImpl<$Res, TimesheetEntryModel>;
  @useResult
  $Res call(
      {String id,
      DateTime date,
      @JsonKey(name: 'project_name') String projectName,
      @JsonKey(name: 'client_name') String? clientName,
      String? description,
      @JsonKey(name: 'duration_minutes') int durationMinutes,
      @JsonKey(name: 'hourly_rate') double? hourlyRate,
      @JsonKey(name: 'is_exported', defaultValue: false) bool isExported});
}

/// @nodoc
class _$TimesheetEntryModelCopyWithImpl<$Res, $Val extends TimesheetEntryModel>
    implements $TimesheetEntryModelCopyWith<$Res> {
  _$TimesheetEntryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TimesheetEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? date = null,
    Object? projectName = null,
    Object? clientName = freezed,
    Object? description = freezed,
    Object? durationMinutes = null,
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
      durationMinutes: null == durationMinutes
          ? _value.durationMinutes
          : durationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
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
abstract class _$$TimesheetEntryModelImplCopyWith<$Res>
    implements $TimesheetEntryModelCopyWith<$Res> {
  factory _$$TimesheetEntryModelImplCopyWith(_$TimesheetEntryModelImpl value,
          $Res Function(_$TimesheetEntryModelImpl) then) =
      __$$TimesheetEntryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      DateTime date,
      @JsonKey(name: 'project_name') String projectName,
      @JsonKey(name: 'client_name') String? clientName,
      String? description,
      @JsonKey(name: 'duration_minutes') int durationMinutes,
      @JsonKey(name: 'hourly_rate') double? hourlyRate,
      @JsonKey(name: 'is_exported', defaultValue: false) bool isExported});
}

/// @nodoc
class __$$TimesheetEntryModelImplCopyWithImpl<$Res>
    extends _$TimesheetEntryModelCopyWithImpl<$Res, _$TimesheetEntryModelImpl>
    implements _$$TimesheetEntryModelImplCopyWith<$Res> {
  __$$TimesheetEntryModelImplCopyWithImpl(_$TimesheetEntryModelImpl _value,
      $Res Function(_$TimesheetEntryModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of TimesheetEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? date = null,
    Object? projectName = null,
    Object? clientName = freezed,
    Object? description = freezed,
    Object? durationMinutes = null,
    Object? hourlyRate = freezed,
    Object? isExported = null,
  }) {
    return _then(_$TimesheetEntryModelImpl(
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
      durationMinutes: null == durationMinutes
          ? _value.durationMinutes
          : durationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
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
@JsonSerializable()
class _$TimesheetEntryModelImpl implements _TimesheetEntryModel {
  const _$TimesheetEntryModelImpl(
      {required this.id,
      required this.date,
      @JsonKey(name: 'project_name') required this.projectName,
      @JsonKey(name: 'client_name') this.clientName,
      this.description,
      @JsonKey(name: 'duration_minutes') required this.durationMinutes,
      @JsonKey(name: 'hourly_rate') this.hourlyRate,
      @JsonKey(name: 'is_exported', defaultValue: false)
      required this.isExported});

  factory _$TimesheetEntryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TimesheetEntryModelImplFromJson(json);

  @override
  final String id;
  @override
  final DateTime date;
  @override
  @JsonKey(name: 'project_name')
  final String projectName;
  @override
  @JsonKey(name: 'client_name')
  final String? clientName;
  @override
  final String? description;
  @override
  @JsonKey(name: 'duration_minutes')
  final int durationMinutes;
  @override
  @JsonKey(name: 'hourly_rate')
  final double? hourlyRate;
  @override
  @JsonKey(name: 'is_exported', defaultValue: false)
  final bool isExported;

  @override
  String toString() {
    return 'TimesheetEntryModel(id: $id, date: $date, projectName: $projectName, clientName: $clientName, description: $description, durationMinutes: $durationMinutes, hourlyRate: $hourlyRate, isExported: $isExported)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TimesheetEntryModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.projectName, projectName) ||
                other.projectName == projectName) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.durationMinutes, durationMinutes) ||
                other.durationMinutes == durationMinutes) &&
            (identical(other.hourlyRate, hourlyRate) ||
                other.hourlyRate == hourlyRate) &&
            (identical(other.isExported, isExported) ||
                other.isExported == isExported));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, date, projectName,
      clientName, description, durationMinutes, hourlyRate, isExported);

  /// Create a copy of TimesheetEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TimesheetEntryModelImplCopyWith<_$TimesheetEntryModelImpl> get copyWith =>
      __$$TimesheetEntryModelImplCopyWithImpl<_$TimesheetEntryModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TimesheetEntryModelImplToJson(
      this,
    );
  }
}

abstract class _TimesheetEntryModel implements TimesheetEntryModel {
  const factory _TimesheetEntryModel(
      {required final String id,
      required final DateTime date,
      @JsonKey(name: 'project_name') required final String projectName,
      @JsonKey(name: 'client_name') final String? clientName,
      final String? description,
      @JsonKey(name: 'duration_minutes') required final int durationMinutes,
      @JsonKey(name: 'hourly_rate') final double? hourlyRate,
      @JsonKey(name: 'is_exported', defaultValue: false)
      required final bool isExported}) = _$TimesheetEntryModelImpl;

  factory _TimesheetEntryModel.fromJson(Map<String, dynamic> json) =
      _$TimesheetEntryModelImpl.fromJson;

  @override
  String get id;
  @override
  DateTime get date;
  @override
  @JsonKey(name: 'project_name')
  String get projectName;
  @override
  @JsonKey(name: 'client_name')
  String? get clientName;
  @override
  String? get description;
  @override
  @JsonKey(name: 'duration_minutes')
  int get durationMinutes;
  @override
  @JsonKey(name: 'hourly_rate')
  double? get hourlyRate;
  @override
  @JsonKey(name: 'is_exported', defaultValue: false)
  bool get isExported;

  /// Create a copy of TimesheetEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TimesheetEntryModelImplCopyWith<_$TimesheetEntryModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
