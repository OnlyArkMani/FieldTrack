// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'report_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AttendanceReportDto _$AttendanceReportDtoFromJson(Map<String, dynamic> json) {
  return _AttendanceReportDto.fromJson(json);
}

/// @nodoc
mixin _$AttendanceReportDto {
  int get totalEmployees => throw _privateConstructorUsedError;
  int get present => throw _privateConstructorUsedError;
  int get absent => throw _privateConstructorUsedError;
  int get late => throw _privateConstructorUsedError;
  double get attendanceRate => throw _privateConstructorUsedError;

  /// Serializes this AttendanceReportDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AttendanceReportDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AttendanceReportDtoCopyWith<AttendanceReportDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AttendanceReportDtoCopyWith<$Res> {
  factory $AttendanceReportDtoCopyWith(
    AttendanceReportDto value,
    $Res Function(AttendanceReportDto) then,
  ) = _$AttendanceReportDtoCopyWithImpl<$Res, AttendanceReportDto>;
  @useResult
  $Res call({
    int totalEmployees,
    int present,
    int absent,
    int late,
    double attendanceRate,
  });
}

/// @nodoc
class _$AttendanceReportDtoCopyWithImpl<$Res, $Val extends AttendanceReportDto>
    implements $AttendanceReportDtoCopyWith<$Res> {
  _$AttendanceReportDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AttendanceReportDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalEmployees = null,
    Object? present = null,
    Object? absent = null,
    Object? late = null,
    Object? attendanceRate = null,
  }) {
    return _then(
      _value.copyWith(
            totalEmployees: null == totalEmployees
                ? _value.totalEmployees
                : totalEmployees // ignore: cast_nullable_to_non_nullable
                      as int,
            present: null == present
                ? _value.present
                : present // ignore: cast_nullable_to_non_nullable
                      as int,
            absent: null == absent
                ? _value.absent
                : absent // ignore: cast_nullable_to_non_nullable
                      as int,
            late: null == late
                ? _value.late
                : late // ignore: cast_nullable_to_non_nullable
                      as int,
            attendanceRate: null == attendanceRate
                ? _value.attendanceRate
                : attendanceRate // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AttendanceReportDtoImplCopyWith<$Res>
    implements $AttendanceReportDtoCopyWith<$Res> {
  factory _$$AttendanceReportDtoImplCopyWith(
    _$AttendanceReportDtoImpl value,
    $Res Function(_$AttendanceReportDtoImpl) then,
  ) = __$$AttendanceReportDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int totalEmployees,
    int present,
    int absent,
    int late,
    double attendanceRate,
  });
}

/// @nodoc
class __$$AttendanceReportDtoImplCopyWithImpl<$Res>
    extends _$AttendanceReportDtoCopyWithImpl<$Res, _$AttendanceReportDtoImpl>
    implements _$$AttendanceReportDtoImplCopyWith<$Res> {
  __$$AttendanceReportDtoImplCopyWithImpl(
    _$AttendanceReportDtoImpl _value,
    $Res Function(_$AttendanceReportDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AttendanceReportDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalEmployees = null,
    Object? present = null,
    Object? absent = null,
    Object? late = null,
    Object? attendanceRate = null,
  }) {
    return _then(
      _$AttendanceReportDtoImpl(
        totalEmployees: null == totalEmployees
            ? _value.totalEmployees
            : totalEmployees // ignore: cast_nullable_to_non_nullable
                  as int,
        present: null == present
            ? _value.present
            : present // ignore: cast_nullable_to_non_nullable
                  as int,
        absent: null == absent
            ? _value.absent
            : absent // ignore: cast_nullable_to_non_nullable
                  as int,
        late: null == late
            ? _value.late
            : late // ignore: cast_nullable_to_non_nullable
                  as int,
        attendanceRate: null == attendanceRate
            ? _value.attendanceRate
            : attendanceRate // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AttendanceReportDtoImpl implements _AttendanceReportDto {
  const _$AttendanceReportDtoImpl({
    required this.totalEmployees,
    required this.present,
    required this.absent,
    required this.late,
    required this.attendanceRate,
  });

  factory _$AttendanceReportDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$AttendanceReportDtoImplFromJson(json);

  @override
  final int totalEmployees;
  @override
  final int present;
  @override
  final int absent;
  @override
  final int late;
  @override
  final double attendanceRate;

  @override
  String toString() {
    return 'AttendanceReportDto(totalEmployees: $totalEmployees, present: $present, absent: $absent, late: $late, attendanceRate: $attendanceRate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AttendanceReportDtoImpl &&
            (identical(other.totalEmployees, totalEmployees) ||
                other.totalEmployees == totalEmployees) &&
            (identical(other.present, present) || other.present == present) &&
            (identical(other.absent, absent) || other.absent == absent) &&
            (identical(other.late, late) || other.late == late) &&
            (identical(other.attendanceRate, attendanceRate) ||
                other.attendanceRate == attendanceRate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    totalEmployees,
    present,
    absent,
    late,
    attendanceRate,
  );

  /// Create a copy of AttendanceReportDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AttendanceReportDtoImplCopyWith<_$AttendanceReportDtoImpl> get copyWith =>
      __$$AttendanceReportDtoImplCopyWithImpl<_$AttendanceReportDtoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AttendanceReportDtoImplToJson(this);
  }
}

abstract class _AttendanceReportDto implements AttendanceReportDto {
  const factory _AttendanceReportDto({
    required final int totalEmployees,
    required final int present,
    required final int absent,
    required final int late,
    required final double attendanceRate,
  }) = _$AttendanceReportDtoImpl;

  factory _AttendanceReportDto.fromJson(Map<String, dynamic> json) =
      _$AttendanceReportDtoImpl.fromJson;

  @override
  int get totalEmployees;
  @override
  int get present;
  @override
  int get absent;
  @override
  int get late;
  @override
  double get attendanceRate;

  /// Create a copy of AttendanceReportDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AttendanceReportDtoImplCopyWith<_$AttendanceReportDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ComplianceReportDto _$ComplianceReportDtoFromJson(Map<String, dynamic> json) {
  return _ComplianceReportDto.fromJson(json);
}

/// @nodoc
mixin _$ComplianceReportDto {
  double get complianceScore => throw _privateConstructorUsedError;
  int get totalViolations => throw _privateConstructorUsedError;
  int get resolvedViolations => throw _privateConstructorUsedError;

  /// Serializes this ComplianceReportDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ComplianceReportDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ComplianceReportDtoCopyWith<ComplianceReportDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ComplianceReportDtoCopyWith<$Res> {
  factory $ComplianceReportDtoCopyWith(
    ComplianceReportDto value,
    $Res Function(ComplianceReportDto) then,
  ) = _$ComplianceReportDtoCopyWithImpl<$Res, ComplianceReportDto>;
  @useResult
  $Res call({
    double complianceScore,
    int totalViolations,
    int resolvedViolations,
  });
}

/// @nodoc
class _$ComplianceReportDtoCopyWithImpl<$Res, $Val extends ComplianceReportDto>
    implements $ComplianceReportDtoCopyWith<$Res> {
  _$ComplianceReportDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ComplianceReportDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? complianceScore = null,
    Object? totalViolations = null,
    Object? resolvedViolations = null,
  }) {
    return _then(
      _value.copyWith(
            complianceScore: null == complianceScore
                ? _value.complianceScore
                : complianceScore // ignore: cast_nullable_to_non_nullable
                      as double,
            totalViolations: null == totalViolations
                ? _value.totalViolations
                : totalViolations // ignore: cast_nullable_to_non_nullable
                      as int,
            resolvedViolations: null == resolvedViolations
                ? _value.resolvedViolations
                : resolvedViolations // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ComplianceReportDtoImplCopyWith<$Res>
    implements $ComplianceReportDtoCopyWith<$Res> {
  factory _$$ComplianceReportDtoImplCopyWith(
    _$ComplianceReportDtoImpl value,
    $Res Function(_$ComplianceReportDtoImpl) then,
  ) = __$$ComplianceReportDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    double complianceScore,
    int totalViolations,
    int resolvedViolations,
  });
}

/// @nodoc
class __$$ComplianceReportDtoImplCopyWithImpl<$Res>
    extends _$ComplianceReportDtoCopyWithImpl<$Res, _$ComplianceReportDtoImpl>
    implements _$$ComplianceReportDtoImplCopyWith<$Res> {
  __$$ComplianceReportDtoImplCopyWithImpl(
    _$ComplianceReportDtoImpl _value,
    $Res Function(_$ComplianceReportDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ComplianceReportDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? complianceScore = null,
    Object? totalViolations = null,
    Object? resolvedViolations = null,
  }) {
    return _then(
      _$ComplianceReportDtoImpl(
        complianceScore: null == complianceScore
            ? _value.complianceScore
            : complianceScore // ignore: cast_nullable_to_non_nullable
                  as double,
        totalViolations: null == totalViolations
            ? _value.totalViolations
            : totalViolations // ignore: cast_nullable_to_non_nullable
                  as int,
        resolvedViolations: null == resolvedViolations
            ? _value.resolvedViolations
            : resolvedViolations // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ComplianceReportDtoImpl implements _ComplianceReportDto {
  const _$ComplianceReportDtoImpl({
    required this.complianceScore,
    required this.totalViolations,
    required this.resolvedViolations,
  });

  factory _$ComplianceReportDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ComplianceReportDtoImplFromJson(json);

  @override
  final double complianceScore;
  @override
  final int totalViolations;
  @override
  final int resolvedViolations;

  @override
  String toString() {
    return 'ComplianceReportDto(complianceScore: $complianceScore, totalViolations: $totalViolations, resolvedViolations: $resolvedViolations)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ComplianceReportDtoImpl &&
            (identical(other.complianceScore, complianceScore) ||
                other.complianceScore == complianceScore) &&
            (identical(other.totalViolations, totalViolations) ||
                other.totalViolations == totalViolations) &&
            (identical(other.resolvedViolations, resolvedViolations) ||
                other.resolvedViolations == resolvedViolations));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    complianceScore,
    totalViolations,
    resolvedViolations,
  );

  /// Create a copy of ComplianceReportDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ComplianceReportDtoImplCopyWith<_$ComplianceReportDtoImpl> get copyWith =>
      __$$ComplianceReportDtoImplCopyWithImpl<_$ComplianceReportDtoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ComplianceReportDtoImplToJson(this);
  }
}

abstract class _ComplianceReportDto implements ComplianceReportDto {
  const factory _ComplianceReportDto({
    required final double complianceScore,
    required final int totalViolations,
    required final int resolvedViolations,
  }) = _$ComplianceReportDtoImpl;

  factory _ComplianceReportDto.fromJson(Map<String, dynamic> json) =
      _$ComplianceReportDtoImpl.fromJson;

  @override
  double get complianceScore;
  @override
  int get totalViolations;
  @override
  int get resolvedViolations;

  /// Create a copy of ComplianceReportDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ComplianceReportDtoImplCopyWith<_$ComplianceReportDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TeamPerformanceReportDto _$TeamPerformanceReportDtoFromJson(
  Map<String, dynamic> json,
) {
  return _TeamPerformanceReportDto.fromJson(json);
}

/// @nodoc
mixin _$TeamPerformanceReportDto {
  String get teamId => throw _privateConstructorUsedError;
  String get teamName => throw _privateConstructorUsedError;
  double get productivityScore => throw _privateConstructorUsedError;
  int get tasksCompleted => throw _privateConstructorUsedError;
  int get totalTasks => throw _privateConstructorUsedError;

  /// Serializes this TeamPerformanceReportDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TeamPerformanceReportDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TeamPerformanceReportDtoCopyWith<TeamPerformanceReportDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TeamPerformanceReportDtoCopyWith<$Res> {
  factory $TeamPerformanceReportDtoCopyWith(
    TeamPerformanceReportDto value,
    $Res Function(TeamPerformanceReportDto) then,
  ) = _$TeamPerformanceReportDtoCopyWithImpl<$Res, TeamPerformanceReportDto>;
  @useResult
  $Res call({
    String teamId,
    String teamName,
    double productivityScore,
    int tasksCompleted,
    int totalTasks,
  });
}

/// @nodoc
class _$TeamPerformanceReportDtoCopyWithImpl<
  $Res,
  $Val extends TeamPerformanceReportDto
>
    implements $TeamPerformanceReportDtoCopyWith<$Res> {
  _$TeamPerformanceReportDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TeamPerformanceReportDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? teamId = null,
    Object? teamName = null,
    Object? productivityScore = null,
    Object? tasksCompleted = null,
    Object? totalTasks = null,
  }) {
    return _then(
      _value.copyWith(
            teamId: null == teamId
                ? _value.teamId
                : teamId // ignore: cast_nullable_to_non_nullable
                      as String,
            teamName: null == teamName
                ? _value.teamName
                : teamName // ignore: cast_nullable_to_non_nullable
                      as String,
            productivityScore: null == productivityScore
                ? _value.productivityScore
                : productivityScore // ignore: cast_nullable_to_non_nullable
                      as double,
            tasksCompleted: null == tasksCompleted
                ? _value.tasksCompleted
                : tasksCompleted // ignore: cast_nullable_to_non_nullable
                      as int,
            totalTasks: null == totalTasks
                ? _value.totalTasks
                : totalTasks // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TeamPerformanceReportDtoImplCopyWith<$Res>
    implements $TeamPerformanceReportDtoCopyWith<$Res> {
  factory _$$TeamPerformanceReportDtoImplCopyWith(
    _$TeamPerformanceReportDtoImpl value,
    $Res Function(_$TeamPerformanceReportDtoImpl) then,
  ) = __$$TeamPerformanceReportDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String teamId,
    String teamName,
    double productivityScore,
    int tasksCompleted,
    int totalTasks,
  });
}

/// @nodoc
class __$$TeamPerformanceReportDtoImplCopyWithImpl<$Res>
    extends
        _$TeamPerformanceReportDtoCopyWithImpl<
          $Res,
          _$TeamPerformanceReportDtoImpl
        >
    implements _$$TeamPerformanceReportDtoImplCopyWith<$Res> {
  __$$TeamPerformanceReportDtoImplCopyWithImpl(
    _$TeamPerformanceReportDtoImpl _value,
    $Res Function(_$TeamPerformanceReportDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TeamPerformanceReportDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? teamId = null,
    Object? teamName = null,
    Object? productivityScore = null,
    Object? tasksCompleted = null,
    Object? totalTasks = null,
  }) {
    return _then(
      _$TeamPerformanceReportDtoImpl(
        teamId: null == teamId
            ? _value.teamId
            : teamId // ignore: cast_nullable_to_non_nullable
                  as String,
        teamName: null == teamName
            ? _value.teamName
            : teamName // ignore: cast_nullable_to_non_nullable
                  as String,
        productivityScore: null == productivityScore
            ? _value.productivityScore
            : productivityScore // ignore: cast_nullable_to_non_nullable
                  as double,
        tasksCompleted: null == tasksCompleted
            ? _value.tasksCompleted
            : tasksCompleted // ignore: cast_nullable_to_non_nullable
                  as int,
        totalTasks: null == totalTasks
            ? _value.totalTasks
            : totalTasks // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TeamPerformanceReportDtoImpl implements _TeamPerformanceReportDto {
  const _$TeamPerformanceReportDtoImpl({
    required this.teamId,
    required this.teamName,
    required this.productivityScore,
    required this.tasksCompleted,
    required this.totalTasks,
  });

  factory _$TeamPerformanceReportDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$TeamPerformanceReportDtoImplFromJson(json);

  @override
  final String teamId;
  @override
  final String teamName;
  @override
  final double productivityScore;
  @override
  final int tasksCompleted;
  @override
  final int totalTasks;

  @override
  String toString() {
    return 'TeamPerformanceReportDto(teamId: $teamId, teamName: $teamName, productivityScore: $productivityScore, tasksCompleted: $tasksCompleted, totalTasks: $totalTasks)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TeamPerformanceReportDtoImpl &&
            (identical(other.teamId, teamId) || other.teamId == teamId) &&
            (identical(other.teamName, teamName) ||
                other.teamName == teamName) &&
            (identical(other.productivityScore, productivityScore) ||
                other.productivityScore == productivityScore) &&
            (identical(other.tasksCompleted, tasksCompleted) ||
                other.tasksCompleted == tasksCompleted) &&
            (identical(other.totalTasks, totalTasks) ||
                other.totalTasks == totalTasks));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    teamId,
    teamName,
    productivityScore,
    tasksCompleted,
    totalTasks,
  );

  /// Create a copy of TeamPerformanceReportDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TeamPerformanceReportDtoImplCopyWith<_$TeamPerformanceReportDtoImpl>
  get copyWith =>
      __$$TeamPerformanceReportDtoImplCopyWithImpl<
        _$TeamPerformanceReportDtoImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TeamPerformanceReportDtoImplToJson(this);
  }
}

abstract class _TeamPerformanceReportDto implements TeamPerformanceReportDto {
  const factory _TeamPerformanceReportDto({
    required final String teamId,
    required final String teamName,
    required final double productivityScore,
    required final int tasksCompleted,
    required final int totalTasks,
  }) = _$TeamPerformanceReportDtoImpl;

  factory _TeamPerformanceReportDto.fromJson(Map<String, dynamic> json) =
      _$TeamPerformanceReportDtoImpl.fromJson;

  @override
  String get teamId;
  @override
  String get teamName;
  @override
  double get productivityScore;
  @override
  int get tasksCompleted;
  @override
  int get totalTasks;

  /// Create a copy of TeamPerformanceReportDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TeamPerformanceReportDtoImplCopyWith<_$TeamPerformanceReportDtoImpl>
  get copyWith => throw _privateConstructorUsedError;
}
