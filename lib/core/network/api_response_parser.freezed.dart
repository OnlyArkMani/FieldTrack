// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'api_response_parser.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ApiResponseParser<T> _$ApiResponseParserFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object?) fromJsonT,
) {
  return _ApiResponseParser<T>.fromJson(json, fromJsonT);
}

/// @nodoc
mixin _$ApiResponseParser<T> {
  bool get success => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  T? get data => throw _privateConstructorUsedError;
  String? get timestamp => throw _privateConstructorUsedError;

  /// Serializes this ApiResponseParser to a JSON map.
  Map<String, dynamic> toJson(Object? Function(T) toJsonT) =>
      throw _privateConstructorUsedError;

  /// Create a copy of ApiResponseParser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ApiResponseParserCopyWith<T, ApiResponseParser<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApiResponseParserCopyWith<T, $Res> {
  factory $ApiResponseParserCopyWith(
    ApiResponseParser<T> value,
    $Res Function(ApiResponseParser<T>) then,
  ) = _$ApiResponseParserCopyWithImpl<T, $Res, ApiResponseParser<T>>;
  @useResult
  $Res call({bool success, String message, T? data, String? timestamp});
}

/// @nodoc
class _$ApiResponseParserCopyWithImpl<
  T,
  $Res,
  $Val extends ApiResponseParser<T>
>
    implements $ApiResponseParserCopyWith<T, $Res> {
  _$ApiResponseParserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ApiResponseParser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? message = null,
    Object? data = freezed,
    Object? timestamp = freezed,
  }) {
    return _then(
      _value.copyWith(
            success: null == success
                ? _value.success
                : success // ignore: cast_nullable_to_non_nullable
                      as bool,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            data: freezed == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as T?,
            timestamp: freezed == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ApiResponseParserImplCopyWith<T, $Res>
    implements $ApiResponseParserCopyWith<T, $Res> {
  factory _$$ApiResponseParserImplCopyWith(
    _$ApiResponseParserImpl<T> value,
    $Res Function(_$ApiResponseParserImpl<T>) then,
  ) = __$$ApiResponseParserImplCopyWithImpl<T, $Res>;
  @override
  @useResult
  $Res call({bool success, String message, T? data, String? timestamp});
}

/// @nodoc
class __$$ApiResponseParserImplCopyWithImpl<T, $Res>
    extends _$ApiResponseParserCopyWithImpl<T, $Res, _$ApiResponseParserImpl<T>>
    implements _$$ApiResponseParserImplCopyWith<T, $Res> {
  __$$ApiResponseParserImplCopyWithImpl(
    _$ApiResponseParserImpl<T> _value,
    $Res Function(_$ApiResponseParserImpl<T>) _then,
  ) : super(_value, _then);

  /// Create a copy of ApiResponseParser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? message = null,
    Object? data = freezed,
    Object? timestamp = freezed,
  }) {
    return _then(
      _$ApiResponseParserImpl<T>(
        success: null == success
            ? _value.success
            : success // ignore: cast_nullable_to_non_nullable
                  as bool,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        data: freezed == data
            ? _value.data
            : data // ignore: cast_nullable_to_non_nullable
                  as T?,
        timestamp: freezed == timestamp
            ? _value.timestamp
            : timestamp // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable(genericArgumentFactories: true)
class _$ApiResponseParserImpl<T> implements _ApiResponseParser<T> {
  const _$ApiResponseParserImpl({
    required this.success,
    required this.message,
    this.data,
    this.timestamp,
  });

  factory _$ApiResponseParserImpl.fromJson(
    Map<String, dynamic> json,
    T Function(Object?) fromJsonT,
  ) => _$$ApiResponseParserImplFromJson(json, fromJsonT);

  @override
  final bool success;
  @override
  final String message;
  @override
  final T? data;
  @override
  final String? timestamp;

  @override
  String toString() {
    return 'ApiResponseParser<$T>(success: $success, message: $message, data: $data, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApiResponseParserImpl<T> &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other.data, data) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    success,
    message,
    const DeepCollectionEquality().hash(data),
    timestamp,
  );

  /// Create a copy of ApiResponseParser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ApiResponseParserImplCopyWith<T, _$ApiResponseParserImpl<T>>
  get copyWith =>
      __$$ApiResponseParserImplCopyWithImpl<T, _$ApiResponseParserImpl<T>>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson(Object? Function(T) toJsonT) {
    return _$$ApiResponseParserImplToJson<T>(this, toJsonT);
  }
}

abstract class _ApiResponseParser<T> implements ApiResponseParser<T> {
  const factory _ApiResponseParser({
    required final bool success,
    required final String message,
    final T? data,
    final String? timestamp,
  }) = _$ApiResponseParserImpl<T>;

  factory _ApiResponseParser.fromJson(
    Map<String, dynamic> json,
    T Function(Object?) fromJsonT,
  ) = _$ApiResponseParserImpl<T>.fromJson;

  @override
  bool get success;
  @override
  String get message;
  @override
  T? get data;
  @override
  String? get timestamp;

  /// Create a copy of ApiResponseParser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ApiResponseParserImplCopyWith<T, _$ApiResponseParserImpl<T>>
  get copyWith => throw _privateConstructorUsedError;
}
