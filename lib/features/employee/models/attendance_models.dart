import 'package:freezed_annotation/freezed_annotation.dart';

part 'attendance_models.freezed.dart';
part 'attendance_models.g.dart';

@freezed
class ShiftResponse with _$ShiftResponse {
  const factory ShiftResponse({
    required String id,
    required String employeeId,
    String? siteId,
    required String shiftDate,
    required String status,
    String? checkInTime,
    String? checkOutTime,
    int? durationMinutes,
    @Default<dynamic>[] List<ShiftEventResponse> events,
  }) = _ShiftResponse;

  factory ShiftResponse.fromJson(Map<String, dynamic> json) =>
      _$ShiftResponseFromJson(json);
}

@freezed
class ShiftEventResponse with _$ShiftEventResponse {
  const factory ShiftEventResponse({
    required String id,
    required String eventType,
    required String eventTime,
    double? latitude,
    double? longitude,
    String? notes,
  }) = _ShiftEventResponse;

  factory ShiftEventResponse.fromJson(Map<String, dynamic> json) =>
      _$ShiftEventResponseFromJson(json);
}

@freezed
class CheckInRequest with _$CheckInRequest {
  const factory CheckInRequest({
    String? siteId,
    double? latitude,
    double? longitude,
    String? notes,
  }) = _CheckInRequest;

  factory CheckInRequest.fromJson(Map<String, dynamic> json) =>
      _$CheckInRequestFromJson(json);
}

@freezed
class CheckOutRequest with _$CheckOutRequest {
  const factory CheckOutRequest({
    double? latitude,
    double? longitude,
    String? notes,
    Map<String, dynamic>? additionalData,
  }) = _CheckOutRequest;

  factory CheckOutRequest.fromJson(Map<String, dynamic> json) =>
      _$CheckOutRequestFromJson(json);
}
