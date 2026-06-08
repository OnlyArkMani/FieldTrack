// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'geofence_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

GeofenceDto _$GeofenceDtoFromJson(Map<String, dynamic> json) {
  return _GeofenceDto.fromJson(json);
}

/// @nodoc
mixin _$GeofenceDto {
  String get id => throw _privateConstructorUsedError;
  String get siteId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  double get radius => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  int get violationsToday => throw _privateConstructorUsedError;
  List<String> get assignedEmployeeIds => throw _privateConstructorUsedError;

  /// Serializes this GeofenceDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GeofenceDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GeofenceDtoCopyWith<GeofenceDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GeofenceDtoCopyWith<$Res> {
  factory $GeofenceDtoCopyWith(
    GeofenceDto value,
    $Res Function(GeofenceDto) then,
  ) = _$GeofenceDtoCopyWithImpl<$Res, GeofenceDto>;
  @useResult
  $Res call({
    String id,
    String siteId,
    String name,
    String type,
    double latitude,
    double longitude,
    double radius,
    bool isActive,
    int violationsToday,
    List<String> assignedEmployeeIds,
  });
}

/// @nodoc
class _$GeofenceDtoCopyWithImpl<$Res, $Val extends GeofenceDto>
    implements $GeofenceDtoCopyWith<$Res> {
  _$GeofenceDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GeofenceDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? siteId = null,
    Object? name = null,
    Object? type = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? radius = null,
    Object? isActive = null,
    Object? violationsToday = null,
    Object? assignedEmployeeIds = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            siteId: null == siteId
                ? _value.siteId
                : siteId // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            latitude: null == latitude
                ? _value.latitude
                : latitude // ignore: cast_nullable_to_non_nullable
                      as double,
            longitude: null == longitude
                ? _value.longitude
                : longitude // ignore: cast_nullable_to_non_nullable
                      as double,
            radius: null == radius
                ? _value.radius
                : radius // ignore: cast_nullable_to_non_nullable
                      as double,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool,
            violationsToday: null == violationsToday
                ? _value.violationsToday
                : violationsToday // ignore: cast_nullable_to_non_nullable
                      as int,
            assignedEmployeeIds: null == assignedEmployeeIds
                ? _value.assignedEmployeeIds
                : assignedEmployeeIds // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$GeofenceDtoImplCopyWith<$Res>
    implements $GeofenceDtoCopyWith<$Res> {
  factory _$$GeofenceDtoImplCopyWith(
    _$GeofenceDtoImpl value,
    $Res Function(_$GeofenceDtoImpl) then,
  ) = __$$GeofenceDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String siteId,
    String name,
    String type,
    double latitude,
    double longitude,
    double radius,
    bool isActive,
    int violationsToday,
    List<String> assignedEmployeeIds,
  });
}

/// @nodoc
class __$$GeofenceDtoImplCopyWithImpl<$Res>
    extends _$GeofenceDtoCopyWithImpl<$Res, _$GeofenceDtoImpl>
    implements _$$GeofenceDtoImplCopyWith<$Res> {
  __$$GeofenceDtoImplCopyWithImpl(
    _$GeofenceDtoImpl _value,
    $Res Function(_$GeofenceDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GeofenceDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? siteId = null,
    Object? name = null,
    Object? type = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? radius = null,
    Object? isActive = null,
    Object? violationsToday = null,
    Object? assignedEmployeeIds = null,
  }) {
    return _then(
      _$GeofenceDtoImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        siteId: null == siteId
            ? _value.siteId
            : siteId // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        latitude: null == latitude
            ? _value.latitude
            : latitude // ignore: cast_nullable_to_non_nullable
                  as double,
        longitude: null == longitude
            ? _value.longitude
            : longitude // ignore: cast_nullable_to_non_nullable
                  as double,
        radius: null == radius
            ? _value.radius
            : radius // ignore: cast_nullable_to_non_nullable
                  as double,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        violationsToday: null == violationsToday
            ? _value.violationsToday
            : violationsToday // ignore: cast_nullable_to_non_nullable
                  as int,
        assignedEmployeeIds: null == assignedEmployeeIds
            ? _value._assignedEmployeeIds
            : assignedEmployeeIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$GeofenceDtoImpl implements _GeofenceDto {
  const _$GeofenceDtoImpl({
    required this.id,
    required this.siteId,
    required this.name,
    required this.type,
    required this.latitude,
    required this.longitude,
    required this.radius,
    required this.isActive,
    required this.violationsToday,
    required final List<String> assignedEmployeeIds,
  }) : _assignedEmployeeIds = assignedEmployeeIds;

  factory _$GeofenceDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$GeofenceDtoImplFromJson(json);

  @override
  final String id;
  @override
  final String siteId;
  @override
  final String name;
  @override
  final String type;
  @override
  final double latitude;
  @override
  final double longitude;
  @override
  final double radius;
  @override
  final bool isActive;
  @override
  final int violationsToday;
  final List<String> _assignedEmployeeIds;
  @override
  List<String> get assignedEmployeeIds {
    if (_assignedEmployeeIds is EqualUnmodifiableListView)
      return _assignedEmployeeIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_assignedEmployeeIds);
  }

  @override
  String toString() {
    return 'GeofenceDto(id: $id, siteId: $siteId, name: $name, type: $type, latitude: $latitude, longitude: $longitude, radius: $radius, isActive: $isActive, violationsToday: $violationsToday, assignedEmployeeIds: $assignedEmployeeIds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GeofenceDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.siteId, siteId) || other.siteId == siteId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.radius, radius) || other.radius == radius) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.violationsToday, violationsToday) ||
                other.violationsToday == violationsToday) &&
            const DeepCollectionEquality().equals(
              other._assignedEmployeeIds,
              _assignedEmployeeIds,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    siteId,
    name,
    type,
    latitude,
    longitude,
    radius,
    isActive,
    violationsToday,
    const DeepCollectionEquality().hash(_assignedEmployeeIds),
  );

  /// Create a copy of GeofenceDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GeofenceDtoImplCopyWith<_$GeofenceDtoImpl> get copyWith =>
      __$$GeofenceDtoImplCopyWithImpl<_$GeofenceDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GeofenceDtoImplToJson(this);
  }
}

abstract class _GeofenceDto implements GeofenceDto {
  const factory _GeofenceDto({
    required final String id,
    required final String siteId,
    required final String name,
    required final String type,
    required final double latitude,
    required final double longitude,
    required final double radius,
    required final bool isActive,
    required final int violationsToday,
    required final List<String> assignedEmployeeIds,
  }) = _$GeofenceDtoImpl;

  factory _GeofenceDto.fromJson(Map<String, dynamic> json) =
      _$GeofenceDtoImpl.fromJson;

  @override
  String get id;
  @override
  String get siteId;
  @override
  String get name;
  @override
  String get type;
  @override
  double get latitude;
  @override
  double get longitude;
  @override
  double get radius;
  @override
  bool get isActive;
  @override
  int get violationsToday;
  @override
  List<String> get assignedEmployeeIds;

  /// Create a copy of GeofenceDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GeofenceDtoImplCopyWith<_$GeofenceDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
