// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'supervisor_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TeamMemberDto _$TeamMemberDtoFromJson(Map<String, dynamic> json) {
  return _TeamMemberDto.fromJson(json);
}

/// @nodoc
mixin _$TeamMemberDto {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get role => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  double get attendancePercent => throw _privateConstructorUsedError;
  int get hoursToday => throw _privateConstructorUsedError;

  /// Serializes this TeamMemberDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TeamMemberDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TeamMemberDtoCopyWith<TeamMemberDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TeamMemberDtoCopyWith<$Res> {
  factory $TeamMemberDtoCopyWith(
    TeamMemberDto value,
    $Res Function(TeamMemberDto) then,
  ) = _$TeamMemberDtoCopyWithImpl<$Res, TeamMemberDto>;
  @useResult
  $Res call({
    String id,
    String name,
    String role,
    String status,
    double attendancePercent,
    int hoursToday,
  });
}

/// @nodoc
class _$TeamMemberDtoCopyWithImpl<$Res, $Val extends TeamMemberDto>
    implements $TeamMemberDtoCopyWith<$Res> {
  _$TeamMemberDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TeamMemberDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? role = null,
    Object? status = null,
    Object? attendancePercent = null,
    Object? hoursToday = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            role: null == role
                ? _value.role
                : role // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            attendancePercent: null == attendancePercent
                ? _value.attendancePercent
                : attendancePercent // ignore: cast_nullable_to_non_nullable
                      as double,
            hoursToday: null == hoursToday
                ? _value.hoursToday
                : hoursToday // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TeamMemberDtoImplCopyWith<$Res>
    implements $TeamMemberDtoCopyWith<$Res> {
  factory _$$TeamMemberDtoImplCopyWith(
    _$TeamMemberDtoImpl value,
    $Res Function(_$TeamMemberDtoImpl) then,
  ) = __$$TeamMemberDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String role,
    String status,
    double attendancePercent,
    int hoursToday,
  });
}

/// @nodoc
class __$$TeamMemberDtoImplCopyWithImpl<$Res>
    extends _$TeamMemberDtoCopyWithImpl<$Res, _$TeamMemberDtoImpl>
    implements _$$TeamMemberDtoImplCopyWith<$Res> {
  __$$TeamMemberDtoImplCopyWithImpl(
    _$TeamMemberDtoImpl _value,
    $Res Function(_$TeamMemberDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TeamMemberDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? role = null,
    Object? status = null,
    Object? attendancePercent = null,
    Object? hoursToday = null,
  }) {
    return _then(
      _$TeamMemberDtoImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _value.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        attendancePercent: null == attendancePercent
            ? _value.attendancePercent
            : attendancePercent // ignore: cast_nullable_to_non_nullable
                  as double,
        hoursToday: null == hoursToday
            ? _value.hoursToday
            : hoursToday // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TeamMemberDtoImpl implements _TeamMemberDto {
  const _$TeamMemberDtoImpl({
    required this.id,
    required this.name,
    required this.role,
    required this.status,
    required this.attendancePercent,
    required this.hoursToday,
  });

  factory _$TeamMemberDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$TeamMemberDtoImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String role;
  @override
  final String status;
  @override
  final double attendancePercent;
  @override
  final int hoursToday;

  @override
  String toString() {
    return 'TeamMemberDto(id: $id, name: $name, role: $role, status: $status, attendancePercent: $attendancePercent, hoursToday: $hoursToday)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TeamMemberDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.attendancePercent, attendancePercent) ||
                other.attendancePercent == attendancePercent) &&
            (identical(other.hoursToday, hoursToday) ||
                other.hoursToday == hoursToday));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    role,
    status,
    attendancePercent,
    hoursToday,
  );

  /// Create a copy of TeamMemberDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TeamMemberDtoImplCopyWith<_$TeamMemberDtoImpl> get copyWith =>
      __$$TeamMemberDtoImplCopyWithImpl<_$TeamMemberDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TeamMemberDtoImplToJson(this);
  }
}

abstract class _TeamMemberDto implements TeamMemberDto {
  const factory _TeamMemberDto({
    required final String id,
    required final String name,
    required final String role,
    required final String status,
    required final double attendancePercent,
    required final int hoursToday,
  }) = _$TeamMemberDtoImpl;

  factory _TeamMemberDto.fromJson(Map<String, dynamic> json) =
      _$TeamMemberDtoImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get role;
  @override
  String get status;
  @override
  double get attendancePercent;
  @override
  int get hoursToday;

  /// Create a copy of TeamMemberDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TeamMemberDtoImplCopyWith<_$TeamMemberDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
