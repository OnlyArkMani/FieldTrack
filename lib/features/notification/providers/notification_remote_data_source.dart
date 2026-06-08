import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_response_parser.dart';
import '../models/notification_models.dart';

final notificationRemoteDataSourceProvider = Provider<NotificationRemoteDataSource>((ref) {
  return NotificationRemoteDataSource(ref.watch(apiClientProvider));
});

class NotificationRemoteDataSource {
  final ApiClient _apiClient;

  NotificationRemoteDataSource(this._apiClient);

  Future<ApiResponseParser<PageResponse<NotificationResponse>>> getNotifications() async {
    return _apiClient.get<PageResponse<NotificationResponse>>(
      'notifications',
      fromJsonT: (json) => PageResponse.fromJson(
        json as Map<String, dynamic>,
        (item) => NotificationResponse.fromJson(item as Map<String, dynamic>),
      ),
    );
  }

  Future<ApiResponseParser<NotificationResponse>> markAsRead(String id) async {
    return _apiClient.post<NotificationResponse>(
      'notifications/$id/read',
      fromJsonT: (json) => NotificationResponse.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<ApiResponseParser<void>> updateDeviceToken(UpdateDeviceTokenRequest request) async {
    return _apiClient.post<void>(
      'notifications/device-token',
      data: request.toJson(),
    );
  }
}
