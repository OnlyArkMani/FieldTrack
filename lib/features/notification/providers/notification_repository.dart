import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_response_parser.dart';
import '../models/notification_models.dart';
import 'notification_remote_data_source.dart';

final notificationRepositoryProvider = Provider<NotificationRepository>((ref) {
  return NotificationRepository(ref.watch(notificationRemoteDataSourceProvider));
});

class NotificationRepository {
  final NotificationRemoteDataSource _remoteDataSource;

  NotificationRepository(this._remoteDataSource);

  Future<ApiResponseParser<PageResponse<NotificationResponse>>> getNotifications() async {
    return _remoteDataSource.getNotifications();
  }

  Future<ApiResponseParser<NotificationResponse>> markAsRead(String id) async {
    return _remoteDataSource.markAsRead(id);
  }

  Future<ApiResponseParser<void>> updateDeviceToken(UpdateDeviceTokenRequest request) async {
    return _remoteDataSource.updateDeviceToken(request);
  }
}
