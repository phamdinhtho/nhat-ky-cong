// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'appointment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$Appointment {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  DateTime get startTime => throw _privateConstructorUsedError;
  DateTime? get endTime => throw _privateConstructorUsedError;
  RecurrenceType get recurrence => throw _privateConstructorUsedError;
  bool get isLunarDate => throw _privateConstructorUsedError;
  int? get reminderMinutes => throw _privateConstructorUsedError;
  String? get colorHex => throw _privateConstructorUsedError;
  String? get category =>
      throw _privateConstructorUsedError; // Phase 3: group appointment
  List<String> get participants => throw _privateConstructorUsedError;
  String? get organizerName => throw _privateConstructorUsedError;

  /// Create a copy of Appointment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AppointmentCopyWith<Appointment> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AppointmentCopyWith<$Res> {
  factory $AppointmentCopyWith(
          Appointment value, $Res Function(Appointment) then) =
      _$AppointmentCopyWithImpl<$Res, Appointment>;
  @useResult
  $Res call(
      {String id,
      String title,
      String? description,
      DateTime startTime,
      DateTime? endTime,
      RecurrenceType recurrence,
      bool isLunarDate,
      int? reminderMinutes,
      String? colorHex,
      String? category,
      List<String> participants,
      String? organizerName});
}

/// @nodoc
class _$AppointmentCopyWithImpl<$Res, $Val extends Appointment>
    implements $AppointmentCopyWith<$Res> {
  _$AppointmentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Appointment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = freezed,
    Object? startTime = null,
    Object? endTime = freezed,
    Object? recurrence = null,
    Object? isLunarDate = null,
    Object? reminderMinutes = freezed,
    Object? colorHex = freezed,
    Object? category = freezed,
    Object? participants = null,
    Object? organizerName = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      startTime: null == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endTime: freezed == endTime
          ? _value.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      recurrence: null == recurrence
          ? _value.recurrence
          : recurrence // ignore: cast_nullable_to_non_nullable
              as RecurrenceType,
      isLunarDate: null == isLunarDate
          ? _value.isLunarDate
          : isLunarDate // ignore: cast_nullable_to_non_nullable
              as bool,
      reminderMinutes: freezed == reminderMinutes
          ? _value.reminderMinutes
          : reminderMinutes // ignore: cast_nullable_to_non_nullable
              as int?,
      colorHex: freezed == colorHex
          ? _value.colorHex
          : colorHex // ignore: cast_nullable_to_non_nullable
              as String?,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String?,
      participants: null == participants
          ? _value.participants
          : participants // ignore: cast_nullable_to_non_nullable
              as List<String>,
      organizerName: freezed == organizerName
          ? _value.organizerName
          : organizerName // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AppointmentImplCopyWith<$Res>
    implements $AppointmentCopyWith<$Res> {
  factory _$$AppointmentImplCopyWith(
          _$AppointmentImpl value, $Res Function(_$AppointmentImpl) then) =
      __$$AppointmentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      String? description,
      DateTime startTime,
      DateTime? endTime,
      RecurrenceType recurrence,
      bool isLunarDate,
      int? reminderMinutes,
      String? colorHex,
      String? category,
      List<String> participants,
      String? organizerName});
}

/// @nodoc
class __$$AppointmentImplCopyWithImpl<$Res>
    extends _$AppointmentCopyWithImpl<$Res, _$AppointmentImpl>
    implements _$$AppointmentImplCopyWith<$Res> {
  __$$AppointmentImplCopyWithImpl(
      _$AppointmentImpl _value, $Res Function(_$AppointmentImpl) _then)
      : super(_value, _then);

  /// Create a copy of Appointment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = freezed,
    Object? startTime = null,
    Object? endTime = freezed,
    Object? recurrence = null,
    Object? isLunarDate = null,
    Object? reminderMinutes = freezed,
    Object? colorHex = freezed,
    Object? category = freezed,
    Object? participants = null,
    Object? organizerName = freezed,
  }) {
    return _then(_$AppointmentImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      startTime: null == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endTime: freezed == endTime
          ? _value.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      recurrence: null == recurrence
          ? _value.recurrence
          : recurrence // ignore: cast_nullable_to_non_nullable
              as RecurrenceType,
      isLunarDate: null == isLunarDate
          ? _value.isLunarDate
          : isLunarDate // ignore: cast_nullable_to_non_nullable
              as bool,
      reminderMinutes: freezed == reminderMinutes
          ? _value.reminderMinutes
          : reminderMinutes // ignore: cast_nullable_to_non_nullable
              as int?,
      colorHex: freezed == colorHex
          ? _value.colorHex
          : colorHex // ignore: cast_nullable_to_non_nullable
              as String?,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String?,
      participants: null == participants
          ? _value._participants
          : participants // ignore: cast_nullable_to_non_nullable
              as List<String>,
      organizerName: freezed == organizerName
          ? _value.organizerName
          : organizerName // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$AppointmentImpl extends _Appointment {
  const _$AppointmentImpl(
      {required this.id,
      required this.title,
      this.description,
      required this.startTime,
      this.endTime,
      required this.recurrence,
      required this.isLunarDate,
      this.reminderMinutes,
      this.colorHex,
      this.category,
      final List<String> participants = const [],
      this.organizerName})
      : _participants = participants,
        super._();

  @override
  final String id;
  @override
  final String title;
  @override
  final String? description;
  @override
  final DateTime startTime;
  @override
  final DateTime? endTime;
  @override
  final RecurrenceType recurrence;
  @override
  final bool isLunarDate;
  @override
  final int? reminderMinutes;
  @override
  final String? colorHex;
  @override
  final String? category;
// Phase 3: group appointment
  final List<String> _participants;
// Phase 3: group appointment
  @override
  @JsonKey()
  List<String> get participants {
    if (_participants is EqualUnmodifiableListView) return _participants;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_participants);
  }

  @override
  final String? organizerName;

  @override
  String toString() {
    return 'Appointment(id: $id, title: $title, description: $description, startTime: $startTime, endTime: $endTime, recurrence: $recurrence, isLunarDate: $isLunarDate, reminderMinutes: $reminderMinutes, colorHex: $colorHex, category: $category, participants: $participants, organizerName: $organizerName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AppointmentImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            (identical(other.recurrence, recurrence) ||
                other.recurrence == recurrence) &&
            (identical(other.isLunarDate, isLunarDate) ||
                other.isLunarDate == isLunarDate) &&
            (identical(other.reminderMinutes, reminderMinutes) ||
                other.reminderMinutes == reminderMinutes) &&
            (identical(other.colorHex, colorHex) ||
                other.colorHex == colorHex) &&
            (identical(other.category, category) ||
                other.category == category) &&
            const DeepCollectionEquality()
                .equals(other._participants, _participants) &&
            (identical(other.organizerName, organizerName) ||
                other.organizerName == organizerName));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      description,
      startTime,
      endTime,
      recurrence,
      isLunarDate,
      reminderMinutes,
      colorHex,
      category,
      const DeepCollectionEquality().hash(_participants),
      organizerName);

  /// Create a copy of Appointment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AppointmentImplCopyWith<_$AppointmentImpl> get copyWith =>
      __$$AppointmentImplCopyWithImpl<_$AppointmentImpl>(this, _$identity);
}

abstract class _Appointment extends Appointment {
  const factory _Appointment(
      {required final String id,
      required final String title,
      final String? description,
      required final DateTime startTime,
      final DateTime? endTime,
      required final RecurrenceType recurrence,
      required final bool isLunarDate,
      final int? reminderMinutes,
      final String? colorHex,
      final String? category,
      final List<String> participants,
      final String? organizerName}) = _$AppointmentImpl;
  const _Appointment._() : super._();

  @override
  String get id;
  @override
  String get title;
  @override
  String? get description;
  @override
  DateTime get startTime;
  @override
  DateTime? get endTime;
  @override
  RecurrenceType get recurrence;
  @override
  bool get isLunarDate;
  @override
  int? get reminderMinutes;
  @override
  String? get colorHex;
  @override
  String? get category; // Phase 3: group appointment
  @override
  List<String> get participants;
  @override
  String? get organizerName;

  /// Create a copy of Appointment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AppointmentImplCopyWith<_$AppointmentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
