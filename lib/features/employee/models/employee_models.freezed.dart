// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'employee_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

EmployeeResponse _$EmployeeResponseFromJson(Map<String, dynamic> json) {
  return _EmployeeResponse.fromJson(json);
}

/// @nodoc
mixin _$EmployeeResponse {
  String get id => throw _privateConstructorUsedError;
  String get firstName => throw _privateConstructorUsedError;
  String get lastName => throw _privateConstructorUsedError;
  String get phoneNumber => throw _privateConstructorUsedError;
  String get role => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String? get teamId => throw _privateConstructorUsedError;
  String? get supervisorId => throw _privateConstructorUsedError;
  bool get isEnabled => throw _privateConstructorUsedError;

  /// Serializes this EmployeeResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EmployeeResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EmployeeResponseCopyWith<EmployeeResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmployeeResponseCopyWith<$Res> {
  factory $EmployeeResponseCopyWith(
    EmployeeResponse value,
    $Res Function(EmployeeResponse) then,
  ) = _$EmployeeResponseCopyWithImpl<$Res, EmployeeResponse>;
  @useResult
  $Res call({
    String id,
    String firstName,
    String lastName,
    String phoneNumber,
    String role,
    String status,
    String? teamId,
    String? supervisorId,
    bool isEnabled,
  });
}

/// @nodoc
class _$EmployeeResponseCopyWithImpl<$Res, $Val extends EmployeeResponse>
    implements $EmployeeResponseCopyWith<$Res> {
  _$EmployeeResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EmployeeResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? phoneNumber = null,
    Object? role = null,
    Object? status = null,
    Object? teamId = freezed,
    Object? supervisorId = freezed,
    Object? isEnabled = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            firstName: null == firstName
                ? _value.firstName
                : firstName // ignore: cast_nullable_to_non_nullable
                      as String,
            lastName: null == lastName
                ? _value.lastName
                : lastName // ignore: cast_nullable_to_non_nullable
                      as String,
            phoneNumber: null == phoneNumber
                ? _value.phoneNumber
                : phoneNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            role: null == role
                ? _value.role
                : role // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            teamId: freezed == teamId
                ? _value.teamId
                : teamId // ignore: cast_nullable_to_non_nullable
                      as String?,
            supervisorId: freezed == supervisorId
                ? _value.supervisorId
                : supervisorId // ignore: cast_nullable_to_non_nullable
                      as String?,
            isEnabled: null == isEnabled
                ? _value.isEnabled
                : isEnabled // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$EmployeeResponseImplCopyWith<$Res>
    implements $EmployeeResponseCopyWith<$Res> {
  factory _$$EmployeeResponseImplCopyWith(
    _$EmployeeResponseImpl value,
    $Res Function(_$EmployeeResponseImpl) then,
  ) = __$$EmployeeResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String firstName,
    String lastName,
    String phoneNumber,
    String role,
    String status,
    String? teamId,
    String? supervisorId,
    bool isEnabled,
  });
}

/// @nodoc
class __$$EmployeeResponseImplCopyWithImpl<$Res>
    extends _$EmployeeResponseCopyWithImpl<$Res, _$EmployeeResponseImpl>
    implements _$$EmployeeResponseImplCopyWith<$Res> {
  __$$EmployeeResponseImplCopyWithImpl(
    _$EmployeeResponseImpl _value,
    $Res Function(_$EmployeeResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EmployeeResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? phoneNumber = null,
    Object? role = null,
    Object? status = null,
    Object? teamId = freezed,
    Object? supervisorId = freezed,
    Object? isEnabled = null,
  }) {
    return _then(
      _$EmployeeResponseImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        firstName: null == firstName
            ? _value.firstName
            : firstName // ignore: cast_nullable_to_non_nullable
                  as String,
        lastName: null == lastName
            ? _value.lastName
            : lastName // ignore: cast_nullable_to_non_nullable
                  as String,
        phoneNumber: null == phoneNumber
            ? _value.phoneNumber
            : phoneNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _value.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        teamId: freezed == teamId
            ? _value.teamId
            : teamId // ignore: cast_nullable_to_non_nullable
                  as String?,
        supervisorId: freezed == supervisorId
            ? _value.supervisorId
            : supervisorId // ignore: cast_nullable_to_non_nullable
                  as String?,
        isEnabled: null == isEnabled
            ? _value.isEnabled
            : isEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EmployeeResponseImpl implements _EmployeeResponse {
  const _$EmployeeResponseImpl({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.phoneNumber,
    required this.role,
    required this.status,
    this.teamId,
    this.supervisorId,
    required this.isEnabled,
  });

  factory _$EmployeeResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$EmployeeResponseImplFromJson(json);

  @override
  final String id;
  @override
  final String firstName;
  @override
  final String lastName;
  @override
  final String phoneNumber;
  @override
  final String role;
  @override
  final String status;
  @override
  final String? teamId;
  @override
  final String? supervisorId;
  @override
  final bool isEnabled;

  @override
  String toString() {
    return 'EmployeeResponse(id: $id, firstName: $firstName, lastName: $lastName, phoneNumber: $phoneNumber, role: $role, status: $status, teamId: $teamId, supervisorId: $supervisorId, isEnabled: $isEnabled)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmployeeResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.teamId, teamId) || other.teamId == teamId) &&
            (identical(other.supervisorId, supervisorId) ||
                other.supervisorId == supervisorId) &&
            (identical(other.isEnabled, isEnabled) ||
                other.isEnabled == isEnabled));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    firstName,
    lastName,
    phoneNumber,
    role,
    status,
    teamId,
    supervisorId,
    isEnabled,
  );

  /// Create a copy of EmployeeResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EmployeeResponseImplCopyWith<_$EmployeeResponseImpl> get copyWith =>
      __$$EmployeeResponseImplCopyWithImpl<_$EmployeeResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$EmployeeResponseImplToJson(this);
  }
}

abstract class _EmployeeResponse implements EmployeeResponse {
  const factory _EmployeeResponse({
    required final String id,
    required final String firstName,
    required final String lastName,
    required final String phoneNumber,
    required final String role,
    required final String status,
    final String? teamId,
    final String? supervisorId,
    required final bool isEnabled,
  }) = _$EmployeeResponseImpl;

  factory _EmployeeResponse.fromJson(Map<String, dynamic> json) =
      _$EmployeeResponseImpl.fromJson;

  @override
  String get id;
  @override
  String get firstName;
  @override
  String get lastName;
  @override
  String get phoneNumber;
  @override
  String get role;
  @override
  String get status;
  @override
  String? get teamId;
  @override
  String? get supervisorId;
  @override
  bool get isEnabled;

  /// Create a copy of EmployeeResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EmployeeResponseImplCopyWith<_$EmployeeResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
