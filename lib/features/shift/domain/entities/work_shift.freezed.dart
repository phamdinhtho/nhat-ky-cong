// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'work_shift.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$WorkShift {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  ShiftType get type => throw _privateConstructorUsedError;
  String get startTime => throw _privateConstructorUsedError;
  String get endTime => throw _privateConstructorUsedError;
  List<int> get workdays => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  bool get isDefault => throw _privateConstructorUsedError;

  /// Create a copy of WorkShift
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkShiftCopyWith<WorkShift> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkShiftCopyWith<$Res> {
  factory $WorkShiftCopyWith(WorkShift value, $Res Function(WorkShift) then) =
      _$WorkShiftCopyWithImpl<$Res, WorkShift>;
  @useResult
  $Res call(
      {String id,
      String name,
      ShiftType type,
      String startTime,
      String endTime,
      List<int> workdays,
      String? description,
      bool isDefault});
}

/// @nodoc
class _$WorkShiftCopyWithImpl<$Res, $Val extends WorkShift>
    implements $WorkShiftCopyWith<$Res> {
  _$WorkShiftCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkShift
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? type = null,
    Object? startTime = null,
    Object? endTime = null,
    Object? workdays = null,
    Object? description = freezed,
    Object? isDefault = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as ShiftType,
      startTime: null == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as String,
      endTime: null == endTime
          ? _value.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as String,
      workdays: null == workdays
          ? _value.workdays
          : workdays // ignore: cast_nullable_to_non_nullable
              as List<int>,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      isDefault: null == isDefault
          ? _value.isDefault
          : isDefault // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WorkShiftImplCopyWith<$Res>
    implements $WorkShiftCopyWith<$Res> {
  factory _$$WorkShiftImplCopyWith(
          _$WorkShiftImpl value, $Res Function(_$WorkShiftImpl) then) =
      __$$WorkShiftImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      ShiftType type,
      String startTime,
      String endTime,
      List<int> workdays,
      String? description,
      bool isDefault});
}

/// @nodoc
class __$$WorkShiftImplCopyWithImpl<$Res>
    extends _$WorkShiftCopyWithImpl<$Res, _$WorkShiftImpl>
    implements _$$WorkShiftImplCopyWith<$Res> {
  __$$WorkShiftImplCopyWithImpl(
      _$WorkShiftImpl _value, $Res Function(_$WorkShiftImpl) _then)
      : super(_value, _then);

  /// Create a copy of WorkShift
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? type = null,
    Object? startTime = null,
    Object? endTime = null,
    Object? workdays = null,
    Object? description = freezed,
    Object? isDefault = null,
  }) {
    return _then(_$WorkShiftImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as ShiftType,
      startTime: null == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as String,
      endTime: null == endTime
          ? _value.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as String,
      workdays: null == workdays
          ? _value._workdays
          : workdays // ignore: cast_nullable_to_non_nullable
              as List<int>,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      isDefault: null == isDefault
          ? _value.isDefault
          : isDefault // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$WorkShiftImpl extends _WorkShift {
  const _$WorkShiftImpl(
      {required this.id,
      required this.name,
      required this.type,
      required this.startTime,
      required this.endTime,
      final List<int> workdays = const [],
      this.description,
      this.isDefault = false})
      : _workdays = workdays,
        super._();

  @override
  final String id;
  @override
  final String name;
  @override
  final ShiftType type;
  @override
  final String startTime;
  @override
  final String endTime;
  final List<int> _workdays;
  @override
  @JsonKey()
  List<int> get workdays {
    if (_workdays is EqualUnmodifiableListView) return _workdays;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_workdays);
  }

  @override
  final String? description;
  @override
  @JsonKey()
  final bool isDefault;

  @override
  String toString() {
    return 'WorkShift(id: $id, name: $name, type: $type, startTime: $startTime, endTime: $endTime, workdays: $workdays, description: $description, isDefault: $isDefault)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkShiftImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            const DeepCollectionEquality().equals(other._workdays, _workdays) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.isDefault, isDefault) ||
                other.isDefault == isDefault));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      type,
      startTime,
      endTime,
      const DeepCollectionEquality().hash(_workdays),
      description,
      isDefault);

  /// Create a copy of WorkShift
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkShiftImplCopyWith<_$WorkShiftImpl> get copyWith =>
      __$$WorkShiftImplCopyWithImpl<_$WorkShiftImpl>(this, _$identity);
}

abstract class _WorkShift extends WorkShift {
  const factory _WorkShift(
      {required final String id,
      required final String name,
      required final ShiftType type,
      required final String startTime,
      required final String endTime,
      final List<int> workdays,
      final String? description,
      final bool isDefault}) = _$WorkShiftImpl;
  const _WorkShift._() : super._();

  @override
  String get id;
  @override
  String get name;
  @override
  ShiftType get type;
  @override
  String get startTime;
  @override
  String get endTime;
  @override
  List<int> get workdays;
  @override
  String? get description;
  @override
  bool get isDefault;

  /// Create a copy of WorkShift
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkShiftImplCopyWith<_$WorkShiftImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
