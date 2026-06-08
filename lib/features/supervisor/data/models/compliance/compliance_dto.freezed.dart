// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'compliance_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ComplianceSnapshot _$ComplianceSnapshotFromJson(Map<String, dynamic> json) {
  return _ComplianceSnapshot.fromJson(json);
}

/// @nodoc
mixin _$ComplianceSnapshot {
  double get overallScore => throw _privateConstructorUsedError;
  int get activeViolations => throw _privateConstructorUsedError;
  int get resolvedToday => throw _privateConstructorUsedError;

  /// Serializes this ComplianceSnapshot to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ComplianceSnapshot
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ComplianceSnapshotCopyWith<ComplianceSnapshot> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ComplianceSnapshotCopyWith<$Res> {
  factory $ComplianceSnapshotCopyWith(
    ComplianceSnapshot value,
    $Res Function(ComplianceSnapshot) then,
  ) = _$ComplianceSnapshotCopyWithImpl<$Res, ComplianceSnapshot>;
  @useResult
  $Res call({double overallScore, int activeViolations, int resolvedToday});
}

/// @nodoc
class _$ComplianceSnapshotCopyWithImpl<$Res, $Val extends ComplianceSnapshot>
    implements $ComplianceSnapshotCopyWith<$Res> {
  _$ComplianceSnapshotCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ComplianceSnapshot
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? overallScore = null,
    Object? activeViolations = null,
    Object? resolvedToday = null,
  }) {
    return _then(
      _value.copyWith(
            overallScore: null == overallScore
                ? _value.overallScore
                : overallScore // ignore: cast_nullable_to_non_nullable
                      as double,
            activeViolations: null == activeViolations
                ? _value.activeViolations
                : activeViolations // ignore: cast_nullable_to_non_nullable
                      as int,
            resolvedToday: null == resolvedToday
                ? _value.resolvedToday
                : resolvedToday // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ComplianceSnapshotImplCopyWith<$Res>
    implements $ComplianceSnapshotCopyWith<$Res> {
  factory _$$ComplianceSnapshotImplCopyWith(
    _$ComplianceSnapshotImpl value,
    $Res Function(_$ComplianceSnapshotImpl) then,
  ) = __$$ComplianceSnapshotImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double overallScore, int activeViolations, int resolvedToday});
}

/// @nodoc
class __$$ComplianceSnapshotImplCopyWithImpl<$Res>
    extends _$ComplianceSnapshotCopyWithImpl<$Res, _$ComplianceSnapshotImpl>
    implements _$$ComplianceSnapshotImplCopyWith<$Res> {
  __$$ComplianceSnapshotImplCopyWithImpl(
    _$ComplianceSnapshotImpl _value,
    $Res Function(_$ComplianceSnapshotImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ComplianceSnapshot
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? overallScore = null,
    Object? activeViolations = null,
    Object? resolvedToday = null,
  }) {
    return _then(
      _$ComplianceSnapshotImpl(
        overallScore: null == overallScore
            ? _value.overallScore
            : overallScore // ignore: cast_nullable_to_non_nullable
                  as double,
        activeViolations: null == activeViolations
            ? _value.activeViolations
            : activeViolations // ignore: cast_nullable_to_non_nullable
                  as int,
        resolvedToday: null == resolvedToday
            ? _value.resolvedToday
            : resolvedToday // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ComplianceSnapshotImpl implements _ComplianceSnapshot {
  const _$ComplianceSnapshotImpl({
    required this.overallScore,
    required this.activeViolations,
    required this.resolvedToday,
  });

  factory _$ComplianceSnapshotImpl.fromJson(Map<String, dynamic> json) =>
      _$$ComplianceSnapshotImplFromJson(json);

  @override
  final double overallScore;
  @override
  final int activeViolations;
  @override
  final int resolvedToday;

  @override
  String toString() {
    return 'ComplianceSnapshot(overallScore: $overallScore, activeViolations: $activeViolations, resolvedToday: $resolvedToday)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ComplianceSnapshotImpl &&
            (identical(other.overallScore, overallScore) ||
                other.overallScore == overallScore) &&
            (identical(other.activeViolations, activeViolations) ||
                other.activeViolations == activeViolations) &&
            (identical(other.resolvedToday, resolvedToday) ||
                other.resolvedToday == resolvedToday));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, overallScore, activeViolations, resolvedToday);

  /// Create a copy of ComplianceSnapshot
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ComplianceSnapshotImplCopyWith<_$ComplianceSnapshotImpl> get copyWith =>
      __$$ComplianceSnapshotImplCopyWithImpl<_$ComplianceSnapshotImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ComplianceSnapshotImplToJson(this);
  }
}

abstract class _ComplianceSnapshot implements ComplianceSnapshot {
  const factory _ComplianceSnapshot({
    required final double overallScore,
    required final int activeViolations,
    required final int resolvedToday,
  }) = _$ComplianceSnapshotImpl;

  factory _ComplianceSnapshot.fromJson(Map<String, dynamic> json) =
      _$ComplianceSnapshotImpl.fromJson;

  @override
  double get overallScore;
  @override
  int get activeViolations;
  @override
  int get resolvedToday;

  /// Create a copy of ComplianceSnapshot
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ComplianceSnapshotImplCopyWith<_$ComplianceSnapshotImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ComplianceViolation _$ComplianceViolationFromJson(Map<String, dynamic> json) {
  return _ComplianceViolation.fromJson(json);
}

/// @nodoc
mixin _$ComplianceViolation {
  String get id => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get employeeId => throw _privateConstructorUsedError;
  String get siteId => throw _privateConstructorUsedError;
  String get timestamp => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get severity => throw _privateConstructorUsedError;

  /// Serializes this ComplianceViolation to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ComplianceViolation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ComplianceViolationCopyWith<ComplianceViolation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ComplianceViolationCopyWith<$Res> {
  factory $ComplianceViolationCopyWith(
    ComplianceViolation value,
    $Res Function(ComplianceViolation) then,
  ) = _$ComplianceViolationCopyWithImpl<$Res, ComplianceViolation>;
  @useResult
  $Res call({
    String id,
    String type,
    String description,
    String employeeId,
    String siteId,
    String timestamp,
    String status,
    String severity,
  });
}

/// @nodoc
class _$ComplianceViolationCopyWithImpl<$Res, $Val extends ComplianceViolation>
    implements $ComplianceViolationCopyWith<$Res> {
  _$ComplianceViolationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ComplianceViolation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? description = null,
    Object? employeeId = null,
    Object? siteId = null,
    Object? timestamp = null,
    Object? status = null,
    Object? severity = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            employeeId: null == employeeId
                ? _value.employeeId
                : employeeId // ignore: cast_nullable_to_non_nullable
                      as String,
            siteId: null == siteId
                ? _value.siteId
                : siteId // ignore: cast_nullable_to_non_nullable
                      as String,
            timestamp: null == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            severity: null == severity
                ? _value.severity
                : severity // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ComplianceViolationImplCopyWith<$Res>
    implements $ComplianceViolationCopyWith<$Res> {
  factory _$$ComplianceViolationImplCopyWith(
    _$ComplianceViolationImpl value,
    $Res Function(_$ComplianceViolationImpl) then,
  ) = __$$ComplianceViolationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String type,
    String description,
    String employeeId,
    String siteId,
    String timestamp,
    String status,
    String severity,
  });
}

/// @nodoc
class __$$ComplianceViolationImplCopyWithImpl<$Res>
    extends _$ComplianceViolationCopyWithImpl<$Res, _$ComplianceViolationImpl>
    implements _$$ComplianceViolationImplCopyWith<$Res> {
  __$$ComplianceViolationImplCopyWithImpl(
    _$ComplianceViolationImpl _value,
    $Res Function(_$ComplianceViolationImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ComplianceViolation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? description = null,
    Object? employeeId = null,
    Object? siteId = null,
    Object? timestamp = null,
    Object? status = null,
    Object? severity = null,
  }) {
    return _then(
      _$ComplianceViolationImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        employeeId: null == employeeId
            ? _value.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as String,
        siteId: null == siteId
            ? _value.siteId
            : siteId // ignore: cast_nullable_to_non_nullable
                  as String,
        timestamp: null == timestamp
            ? _value.timestamp
            : timestamp // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        severity: null == severity
            ? _value.severity
            : severity // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ComplianceViolationImpl implements _ComplianceViolation {
  const _$ComplianceViolationImpl({
    required this.id,
    required this.type,
    required this.description,
    required this.employeeId,
    required this.siteId,
    required this.timestamp,
    required this.status,
    required this.severity,
  });

  factory _$ComplianceViolationImpl.fromJson(Map<String, dynamic> json) =>
      _$$ComplianceViolationImplFromJson(json);

  @override
  final String id;
  @override
  final String type;
  @override
  final String description;
  @override
  final String employeeId;
  @override
  final String siteId;
  @override
  final String timestamp;
  @override
  final String status;
  @override
  final String severity;

  @override
  String toString() {
    return 'ComplianceViolation(id: $id, type: $type, description: $description, employeeId: $employeeId, siteId: $siteId, timestamp: $timestamp, status: $status, severity: $severity)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ComplianceViolationImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.siteId, siteId) || other.siteId == siteId) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.severity, severity) ||
                other.severity == severity));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    type,
    description,
    employeeId,
    siteId,
    timestamp,
    status,
    severity,
  );

  /// Create a copy of ComplianceViolation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ComplianceViolationImplCopyWith<_$ComplianceViolationImpl> get copyWith =>
      __$$ComplianceViolationImplCopyWithImpl<_$ComplianceViolationImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ComplianceViolationImplToJson(this);
  }
}

abstract class _ComplianceViolation implements ComplianceViolation {
  const factory _ComplianceViolation({
    required final String id,
    required final String type,
    required final String description,
    required final String employeeId,
    required final String siteId,
    required final String timestamp,
    required final String status,
    required final String severity,
  }) = _$ComplianceViolationImpl;

  factory _ComplianceViolation.fromJson(Map<String, dynamic> json) =
      _$ComplianceViolationImpl.fromJson;

  @override
  String get id;
  @override
  String get type;
  @override
  String get description;
  @override
  String get employeeId;
  @override
  String get siteId;
  @override
  String get timestamp;
  @override
  String get status;
  @override
  String get severity;

  /// Create a copy of ComplianceViolation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ComplianceViolationImplCopyWith<_$ComplianceViolationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
