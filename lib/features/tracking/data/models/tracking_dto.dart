import 'package:freezed_annotation/freezed_annotation.dart';

part 'tracking_dto.freezed.dart';
part 'tracking_dto.g.dart';

@freezed
class RecordLocationRequest with _$RecordLocationRequest {
  const factory RecordLocationRequest({
    required double latitude,
    required double longitude,
    required double accuracyMeters,
    required String provider,
    required bool isMocked,
    required int batteryLevel,
    required bool isPowerSavingMode,
    required String recordedAt,
  }) = _RecordLocationRequest;

  factory RecordLocationRequest.fromJson(Map<String, dynamic> json) =>
      _$RecordLocationRequestFromJson(json);
}

@freezed
class LocationRecordResponse with _$LocationRecordResponse {
  const factory LocationRecordResponse({
    required String id,
    required String employeeId,
    required double latitude,
    required double longitude,
    required String recordedAt,
    required double accuracyMeters,
  }) = _LocationRecordResponse;

  factory LocationRecordResponse.fromJson(Map<String, dynamic> json) =>
      _$LocationRecordResponseFromJson(json);
}

@freezed
class LastKnownLocationResponse with _$LastKnownLocationResponse {
  const factory LastKnownLocationResponse({
    required String employeeId,
    required double latitude,
    required double longitude,
    required String recordedAt,
    required double accuracyMeters,
    required bool isStale,
  }) = _LastKnownLocationResponse;

  factory LastKnownLocationResponse.fromJson(Map<String, dynamic> json) =>
      _$LastKnownLocationResponseFromJson(json);
}

@freezed
class DailyRouteResponse with _$DailyRouteResponse {
  const factory DailyRouteResponse({
    required String employeeId,
    required String date,
    required double totalDistanceKm,
    @Default<dynamic>[] List<LocationRecordResponse> locations,
  }) = _DailyRouteResponse;

  factory DailyRouteResponse.fromJson(Map<String, dynamic> json) =>
      _$DailyRouteResponseFromJson(json);
}

@freezed
class DistanceResponse with _$DistanceResponse {
  const factory DistanceResponse({
    required String employeeId,
    required String date,
    required double distanceKm,
  }) = _DistanceResponse;

  factory DistanceResponse.fromJson(Map<String, dynamic> json) =>
      _$DistanceResponseFromJson(json);
}

@freezed
class GpsHealthResponse with _$GpsHealthResponse {
  const factory GpsHealthResponse({
    required String employeeId,
    required String date,
    required int totalRecords,
    required double avgAccuracyMeters,
    required Map<String, int> accuracyDistribution,
    required int gpsDisabledDurationMinutes,
    required bool isHealthy,
  }) = _GpsHealthResponse;

  factory GpsHealthResponse.fromJson(Map<String, dynamic> json) =>
      _$GpsHealthResponseFromJson(json);
}
