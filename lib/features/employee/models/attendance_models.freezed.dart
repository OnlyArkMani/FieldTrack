// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ShiftResponse _$ShiftResponseFromJson(Map<String, dynamic> json) {
  return _ShiftResponse.fromJson(json);
}

/// @nodoc
mixin _$ShiftResponse {
  String get id => throw _privateConstructorUsedError;
  String get employeeId => throw _privateConstructorUsedError;
  String? get siteId => throw _privateConstructorUsedError;
  String get shiftDate => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String? get checkInTime => throw _privateConstructorUsedError;
  String? get checkOutTime => throw _privateConstructorUsedError;
  int? get durationMinutes => throw _privateConstructorUsedError;
  List<ShiftEventResponse> get events => throw _privateConstructorUsedError;

  /// Serializes this ShiftResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ShiftResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShiftResponseCopyWith<ShiftResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShiftResponseCopyWith<$Res> {
  factory $ShiftResponseCopyWith(
    ShiftResponse value,
    $Res Function(ShiftResponse) then,
  ) = _$ShiftResponseCopyWithImpl<$Res, ShiftResponse>;
  @useResult
  $Res call({
    String id,
    String employeeId,
    String? siteId,
    String shiftDate,
    String status,
    String? checkInTime,
    String? checkOutTime,
    int? durationMinutes,
    List<ShiftEventResponse> events,
  });
}

/// @nodoc
class _$ShiftResponseCopyWithImpl<$Res, $Val extends ShiftResponse>
    implements $ShiftResponseCopyWith<$Res> {
  _$ShiftResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ShiftResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? employeeId = null,
    Object? siteId = freezed,
    Object? shiftDate = null,
    Object? status = null,
    Object? checkInTime = freezed,
    Object? checkOutTime = freezed,
    Object? durationMinutes = freezed,
    Object? events = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            employeeId: null == employeeId
                ? _value.employeeId
                : employeeId // ignore: cast_nullable_to_non_nullable
                      as String,
            siteId: freezed == siteId
                ? _value.siteId
                : siteId // ignore: cast_nullable_to_non_nullable
                      as String?,
            shiftDate: null == shiftDate
                ? _value.shiftDate
                : shiftDate // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            checkInTime: freezed == checkInTime
                ? _value.checkInTime
                : checkInTime // ignore: cast_nullable_to_non_nullable
                      as String?,
            checkOutTime: freezed == checkOutTime
                ? _value.checkOutTime
                : checkOutTime // ignore: cast_nullable_to_non_nullable
                      as String?,
            durationMinutes: freezed == durationMinutes
                ? _value.durationMinutes
                : durationMinutes // ignore: cast_nullable_to_non_nullable
                      as int?,
            events: null == events
                ? _value.events
                : events // ignore: cast_nullable_to_non_nullable
                      as List<ShiftEventResponse>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ShiftResponseImplCopyWith<$Res>
    implements $ShiftResponseCopyWith<$Res> {
  factory _$$ShiftResponseImplCopyWith(
    _$ShiftResponseImpl value,
    $Res Function(_$ShiftResponseImpl) then,
  ) = __$$ShiftResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String employeeId,
    String? siteId,
    String shiftDate,
    String status,
    String? checkInTime,
    String? checkOutTime,
    int? durationMinutes,
    List<ShiftEventResponse> events,
  });
}

/// @nodoc
class __$$ShiftResponseImplCopyWithImpl<$Res>
    extends _$ShiftResponseCopyWithImpl<$Res, _$ShiftResponseImpl>
    implements _$$ShiftResponseImplCopyWith<$Res> {
  __$$ShiftResponseImplCopyWithImpl(
    _$ShiftResponseImpl _value,
    $Res Function(_$ShiftResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ShiftResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? employeeId = null,
    Object? siteId = freezed,
    Object? shiftDate = null,
    Object? status = null,
    Object? checkInTime = freezed,
    Object? checkOutTime = freezed,
    Object? durationMinutes = freezed,
    Object? events = null,
  }) {
    return _then(
      _$ShiftResponseImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        employeeId: null == employeeId
            ? _value.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as String,
        siteId: freezed == siteId
            ? _value.siteId
            : siteId // ignore: cast_nullable_to_non_nullable
                  as String?,
        shiftDate: null == shiftDate
            ? _value.shiftDate
            : shiftDate // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        checkInTime: freezed == checkInTime
            ? _value.checkInTime
            : checkInTime // ignore: cast_nullable_to_non_nullable
                  as String?,
        checkOutTime: freezed == checkOutTime
            ? _value.checkOutTime
            : checkOutTime // ignore: cast_nullable_to_non_nullable
                  as String?,
        durationMinutes: freezed == durationMinutes
            ? _value.durationMinutes
            : durationMinutes // ignore: cast_nullable_to_non_nullable
                  as int?,
        events: null == events
            ? _value._events
            : events // ignore: cast_nullable_to_non_nullable
                  as List<ShiftEventResponse>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ShiftResponseImpl implements _ShiftResponse {
  const _$ShiftResponseImpl({
    required this.id,
    required this.employeeId,
    this.siteId,
    required this.shiftDate,
    required this.status,
    this.checkInTime,
    this.checkOutTime,
    this.durationMinutes,
    final List<ShiftEventResponse> events = const [],
  }) : _events = events;

  factory _$ShiftResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShiftResponseImplFromJson(json);

  @override
  final String id;
  @override
  final String employeeId;
  @override
  final String? siteId;
  @override
  final String shiftDate;
  @override
  final String status;
  @override
  final String? checkInTime;
  @override
  final String? checkOutTime;
  @override
  final int? durationMinutes;
  final List<ShiftEventResponse> _events;
  @override
  @JsonKey()
  List<ShiftEventResponse> get events {
    if (_events is EqualUnmodifiableListView) return _events;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_events);
  }

  @override
  String toString() {
    return 'ShiftResponse(id: $id, employeeId: $employeeId, siteId: $siteId, shiftDate: $shiftDate, status: $status, checkInTime: $checkInTime, checkOutTime: $checkOutTime, durationMinutes: $durationMinutes, events: $events)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShiftResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.siteId, siteId) || other.siteId == siteId) &&
            (identical(other.shiftDate, shiftDate) ||
                other.shiftDate == shiftDate) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.checkInTime, checkInTime) ||
                other.checkInTime == checkInTime) &&
            (identical(other.checkOutTime, checkOutTime) ||
                other.checkOutTime == checkOutTime) &&
            (identical(other.durationMinutes, durationMinutes) ||
                other.durationMinutes == durationMinutes) &&
            const DeepCollectionEquality().equals(other._events, _events));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    employeeId,
    siteId,
    shiftDate,
    status,
    checkInTime,
    checkOutTime,
    durationMinutes,
    const DeepCollectionEquality().hash(_events),
  );

  /// Create a copy of ShiftResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShiftResponseImplCopyWith<_$ShiftResponseImpl> get copyWith =>
      __$$ShiftResponseImplCopyWithImpl<_$ShiftResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ShiftResponseImplToJson(this);
  }
}

abstract class _ShiftResponse implements ShiftResponse {
  const factory _ShiftResponse({
    required final String id,
    required final String employeeId,
    final String? siteId,
    required final String shiftDate,
    required final String status,
    final String? checkInTime,
    final String? checkOutTime,
    final int? durationMinutes,
    final List<ShiftEventResponse> events,
  }) = _$ShiftResponseImpl;

  factory _ShiftResponse.fromJson(Map<String, dynamic> json) =
      _$ShiftResponseImpl.fromJson;

  @override
  String get id;
  @override
  String get employeeId;
  @override
  String? get siteId;
  @override
  String get shiftDate;
  @override
  String get status;
  @override
  String? get checkInTime;
  @override
  String? get checkOutTime;
  @override
  int? get durationMinutes;
  @override
  List<ShiftEventResponse> get events;

  /// Create a copy of ShiftResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShiftResponseImplCopyWith<_$ShiftResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ShiftEventResponse _$ShiftEventResponseFromJson(Map<String, dynamic> json) {
  return _ShiftEventResponse.fromJson(json);
}

/// @nodoc
mixin _$ShiftEventResponse {
  String get id => throw _privateConstructorUsedError;
  String get eventType => throw _privateConstructorUsedError;
  String get eventTime => throw _privateConstructorUsedError;
  double? get latitude => throw _privateConstructorUsedError;
  double? get longitude => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this ShiftEventResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ShiftEventResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShiftEventResponseCopyWith<ShiftEventResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShiftEventResponseCopyWith<$Res> {
  factory $ShiftEventResponseCopyWith(
    ShiftEventResponse value,
    $Res Function(ShiftEventResponse) then,
  ) = _$ShiftEventResponseCopyWithImpl<$Res, ShiftEventResponse>;
  @useResult
  $Res call({
    String id,
    String eventType,
    String eventTime,
    double? latitude,
    double? longitude,
    String? notes,
  });
}

/// @nodoc
class _$ShiftEventResponseCopyWithImpl<$Res, $Val extends ShiftEventResponse>
    implements $ShiftEventResponseCopyWith<$Res> {
  _$ShiftEventResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ShiftEventResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? eventType = null,
    Object? eventTime = null,
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            eventType: null == eventType
                ? _value.eventType
                : eventType // ignore: cast_nullable_to_non_nullable
                      as String,
            eventTime: null == eventTime
                ? _value.eventTime
                : eventTime // ignore: cast_nullable_to_non_nullable
                      as String,
            latitude: freezed == latitude
                ? _value.latitude
                : latitude // ignore: cast_nullable_to_non_nullable
                      as double?,
            longitude: freezed == longitude
                ? _value.longitude
                : longitude // ignore: cast_nullable_to_non_nullable
                      as double?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ShiftEventResponseImplCopyWith<$Res>
    implements $ShiftEventResponseCopyWith<$Res> {
  factory _$$ShiftEventResponseImplCopyWith(
    _$ShiftEventResponseImpl value,
    $Res Function(_$ShiftEventResponseImpl) then,
  ) = __$$ShiftEventResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String eventType,
    String eventTime,
    double? latitude,
    double? longitude,
    String? notes,
  });
}

/// @nodoc
class __$$ShiftEventResponseImplCopyWithImpl<$Res>
    extends _$ShiftEventResponseCopyWithImpl<$Res, _$ShiftEventResponseImpl>
    implements _$$ShiftEventResponseImplCopyWith<$Res> {
  __$$ShiftEventResponseImplCopyWithImpl(
    _$ShiftEventResponseImpl _value,
    $Res Function(_$ShiftEventResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ShiftEventResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? eventType = null,
    Object? eventTime = null,
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _$ShiftEventResponseImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        eventType: null == eventType
            ? _value.eventType
            : eventType // ignore: cast_nullable_to_non_nullable
                  as String,
        eventTime: null == eventTime
            ? _value.eventTime
            : eventTime // ignore: cast_nullable_to_non_nullable
                  as String,
        latitude: freezed == latitude
            ? _value.latitude
            : latitude // ignore: cast_nullable_to_non_nullable
                  as double?,
        longitude: freezed == longitude
            ? _value.longitude
            : longitude // ignore: cast_nullable_to_non_nullable
                  as double?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ShiftEventResponseImpl implements _ShiftEventResponse {
  const _$ShiftEventResponseImpl({
    required this.id,
    required this.eventType,
    required this.eventTime,
    this.latitude,
    this.longitude,
    this.notes,
  });

  factory _$ShiftEventResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShiftEventResponseImplFromJson(json);

  @override
  final String id;
  @override
  final String eventType;
  @override
  final String eventTime;
  @override
  final double? latitude;
  @override
  final double? longitude;
  @override
  final String? notes;

  @override
  String toString() {
    return 'ShiftEventResponse(id: $id, eventType: $eventType, eventTime: $eventTime, latitude: $latitude, longitude: $longitude, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShiftEventResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.eventType, eventType) ||
                other.eventType == eventType) &&
            (identical(other.eventTime, eventTime) ||
                other.eventTime == eventTime) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    eventType,
    eventTime,
    latitude,
    longitude,
    notes,
  );

  /// Create a copy of ShiftEventResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShiftEventResponseImplCopyWith<_$ShiftEventResponseImpl> get copyWith =>
      __$$ShiftEventResponseImplCopyWithImpl<_$ShiftEventResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ShiftEventResponseImplToJson(this);
  }
}

abstract class _ShiftEventResponse implements ShiftEventResponse {
  const factory _ShiftEventResponse({
    required final String id,
    required final String eventType,
    required final String eventTime,
    final double? latitude,
    final double? longitude,
    final String? notes,
  }) = _$ShiftEventResponseImpl;

  factory _ShiftEventResponse.fromJson(Map<String, dynamic> json) =
      _$ShiftEventResponseImpl.fromJson;

  @override
  String get id;
  @override
  String get eventType;
  @override
  String get eventTime;
  @override
  double? get latitude;
  @override
  double? get longitude;
  @override
  String? get notes;

  /// Create a copy of ShiftEventResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShiftEventResponseImplCopyWith<_$ShiftEventResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CheckInRequest _$CheckInRequestFromJson(Map<String, dynamic> json) {
  return _CheckInRequest.fromJson(json);
}

/// @nodoc
mixin _$CheckInRequest {
  String? get siteId => throw _privateConstructorUsedError;
  double? get latitude => throw _privateConstructorUsedError;
  double? get longitude => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this CheckInRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CheckInRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CheckInRequestCopyWith<CheckInRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CheckInRequestCopyWith<$Res> {
  factory $CheckInRequestCopyWith(
    CheckInRequest value,
    $Res Function(CheckInRequest) then,
  ) = _$CheckInRequestCopyWithImpl<$Res, CheckInRequest>;
  @useResult
  $Res call({
    String? siteId,
    double? latitude,
    double? longitude,
    String? notes,
  });
}

/// @nodoc
class _$CheckInRequestCopyWithImpl<$Res, $Val extends CheckInRequest>
    implements $CheckInRequestCopyWith<$Res> {
  _$CheckInRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CheckInRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? siteId = freezed,
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _value.copyWith(
            siteId: freezed == siteId
                ? _value.siteId
                : siteId // ignore: cast_nullable_to_non_nullable
                      as String?,
            latitude: freezed == latitude
                ? _value.latitude
                : latitude // ignore: cast_nullable_to_non_nullable
                      as double?,
            longitude: freezed == longitude
                ? _value.longitude
                : longitude // ignore: cast_nullable_to_non_nullable
                      as double?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CheckInRequestImplCopyWith<$Res>
    implements $CheckInRequestCopyWith<$Res> {
  factory _$$CheckInRequestImplCopyWith(
    _$CheckInRequestImpl value,
    $Res Function(_$CheckInRequestImpl) then,
  ) = __$$CheckInRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? siteId,
    double? latitude,
    double? longitude,
    String? notes,
  });
}

/// @nodoc
class __$$CheckInRequestImplCopyWithImpl<$Res>
    extends _$CheckInRequestCopyWithImpl<$Res, _$CheckInRequestImpl>
    implements _$$CheckInRequestImplCopyWith<$Res> {
  __$$CheckInRequestImplCopyWithImpl(
    _$CheckInRequestImpl _value,
    $Res Function(_$CheckInRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CheckInRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? siteId = freezed,
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _$CheckInRequestImpl(
        siteId: freezed == siteId
            ? _value.siteId
            : siteId // ignore: cast_nullable_to_non_nullable
                  as String?,
        latitude: freezed == latitude
            ? _value.latitude
            : latitude // ignore: cast_nullable_to_non_nullable
                  as double?,
        longitude: freezed == longitude
            ? _value.longitude
            : longitude // ignore: cast_nullable_to_non_nullable
                  as double?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CheckInRequestImpl implements _CheckInRequest {
  const _$CheckInRequestImpl({
    this.siteId,
    this.latitude,
    this.longitude,
    this.notes,
  });

  factory _$CheckInRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$CheckInRequestImplFromJson(json);

  @override
  final String? siteId;
  @override
  final double? latitude;
  @override
  final double? longitude;
  @override
  final String? notes;

  @override
  String toString() {
    return 'CheckInRequest(siteId: $siteId, latitude: $latitude, longitude: $longitude, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CheckInRequestImpl &&
            (identical(other.siteId, siteId) || other.siteId == siteId) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, siteId, latitude, longitude, notes);

  /// Create a copy of CheckInRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CheckInRequestImplCopyWith<_$CheckInRequestImpl> get copyWith =>
      __$$CheckInRequestImplCopyWithImpl<_$CheckInRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CheckInRequestImplToJson(this);
  }
}

abstract class _CheckInRequest implements CheckInRequest {
  const factory _CheckInRequest({
    final String? siteId,
    final double? latitude,
    final double? longitude,
    final String? notes,
  }) = _$CheckInRequestImpl;

  factory _CheckInRequest.fromJson(Map<String, dynamic> json) =
      _$CheckInRequestImpl.fromJson;

  @override
  String? get siteId;
  @override
  double? get latitude;
  @override
  double? get longitude;
  @override
  String? get notes;

  /// Create a copy of CheckInRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CheckInRequestImplCopyWith<_$CheckInRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CheckOutRequest _$CheckOutRequestFromJson(Map<String, dynamic> json) {
  return _CheckOutRequest.fromJson(json);
}

/// @nodoc
mixin _$CheckOutRequest {
  double? get latitude => throw _privateConstructorUsedError;
  double? get longitude => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  Map<String, dynamic>? get additionalData =>
      throw _privateConstructorUsedError;

  /// Serializes this CheckOutRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CheckOutRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CheckOutRequestCopyWith<CheckOutRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CheckOutRequestCopyWith<$Res> {
  factory $CheckOutRequestCopyWith(
    CheckOutRequest value,
    $Res Function(CheckOutRequest) then,
  ) = _$CheckOutRequestCopyWithImpl<$Res, CheckOutRequest>;
  @useResult
  $Res call({
    double? latitude,
    double? longitude,
    String? notes,
    Map<String, dynamic>? additionalData,
  });
}

/// @nodoc
class _$CheckOutRequestCopyWithImpl<$Res, $Val extends CheckOutRequest>
    implements $CheckOutRequestCopyWith<$Res> {
  _$CheckOutRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CheckOutRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? notes = freezed,
    Object? additionalData = freezed,
  }) {
    return _then(
      _value.copyWith(
            latitude: freezed == latitude
                ? _value.latitude
                : latitude // ignore: cast_nullable_to_non_nullable
                      as double?,
            longitude: freezed == longitude
                ? _value.longitude
                : longitude // ignore: cast_nullable_to_non_nullable
                      as double?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            additionalData: freezed == additionalData
                ? _value.additionalData
                : additionalData // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CheckOutRequestImplCopyWith<$Res>
    implements $CheckOutRequestCopyWith<$Res> {
  factory _$$CheckOutRequestImplCopyWith(
    _$CheckOutRequestImpl value,
    $Res Function(_$CheckOutRequestImpl) then,
  ) = __$$CheckOutRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    double? latitude,
    double? longitude,
    String? notes,
    Map<String, dynamic>? additionalData,
  });
}

/// @nodoc
class __$$CheckOutRequestImplCopyWithImpl<$Res>
    extends _$CheckOutRequestCopyWithImpl<$Res, _$CheckOutRequestImpl>
    implements _$$CheckOutRequestImplCopyWith<$Res> {
  __$$CheckOutRequestImplCopyWithImpl(
    _$CheckOutRequestImpl _value,
    $Res Function(_$CheckOutRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CheckOutRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? notes = freezed,
    Object? additionalData = freezed,
  }) {
    return _then(
      _$CheckOutRequestImpl(
        latitude: freezed == latitude
            ? _value.latitude
            : latitude // ignore: cast_nullable_to_non_nullable
                  as double?,
        longitude: freezed == longitude
            ? _value.longitude
            : longitude // ignore: cast_nullable_to_non_nullable
                  as double?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        additionalData: freezed == additionalData
            ? _value._additionalData
            : additionalData // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CheckOutRequestImpl implements _CheckOutRequest {
  const _$CheckOutRequestImpl({
    this.latitude,
    this.longitude,
    this.notes,
    final Map<String, dynamic>? additionalData,
  }) : _additionalData = additionalData;

  factory _$CheckOutRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$CheckOutRequestImplFromJson(json);

  @override
  final double? latitude;
  @override
  final double? longitude;
  @override
  final String? notes;
  final Map<String, dynamic>? _additionalData;
  @override
  Map<String, dynamic>? get additionalData {
    final value = _additionalData;
    if (value == null) return null;
    if (_additionalData is EqualUnmodifiableMapView) return _additionalData;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'CheckOutRequest(latitude: $latitude, longitude: $longitude, notes: $notes, additionalData: $additionalData)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CheckOutRequestImpl &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            const DeepCollectionEquality().equals(
              other._additionalData,
              _additionalData,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    latitude,
    longitude,
    notes,
    const DeepCollectionEquality().hash(_additionalData),
  );

  /// Create a copy of CheckOutRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CheckOutRequestImplCopyWith<_$CheckOutRequestImpl> get copyWith =>
      __$$CheckOutRequestImplCopyWithImpl<_$CheckOutRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CheckOutRequestImplToJson(this);
  }
}

abstract class _CheckOutRequest implements CheckOutRequest {
  const factory _CheckOutRequest({
    final double? latitude,
    final double? longitude,
    final String? notes,
    final Map<String, dynamic>? additionalData,
  }) = _$CheckOutRequestImpl;

  factory _CheckOutRequest.fromJson(Map<String, dynamic> json) =
      _$CheckOutRequestImpl.fromJson;

  @override
  double? get latitude;
  @override
  double? get longitude;
  @override
  String? get notes;
  @override
  Map<String, dynamic>? get additionalData;

  /// Create a copy of CheckOutRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CheckOutRequestImplCopyWith<_$CheckOutRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
