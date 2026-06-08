import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_models.freezed.dart';
part 'notification_models.g.dart';

@freezed
class NotificationResponse with _$NotificationResponse {
  const factory NotificationResponse({
    required String id,
    required String recipientId,
    required String type,
    required String title,
    required String body,
    String? referenceId,
    String? referenceType,
    required bool isRead,
    String? readAt,
    required String createdAt,
  }) = _NotificationResponse;

  factory NotificationResponse.fromJson(Map<String, dynamic> json) =>
      _$NotificationResponseFromJson(json);
}

@freezed
class UpdateDeviceTokenRequest with _$UpdateDeviceTokenRequest {
  const factory UpdateDeviceTokenRequest({
    required String deviceToken,
    required String deviceType,
  }) = _UpdateDeviceTokenRequest;

  factory UpdateDeviceTokenRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateDeviceTokenRequestFromJson(json);
}

@Freezed(genericArgumentFactories: true)
class PageResponse<T> with _$PageResponse<T> {
  const factory PageResponse({
    required List<T> content,
    required int totalElements,
    required int totalPages,
    required int size,
    required int number,
  }) = _PageResponse;

  factory PageResponse.fromJson(Map<String, dynamic> json, T Function(Object?) fromJsonT) =>
      _$PageResponseFromJson(json, fromJsonT);
}
