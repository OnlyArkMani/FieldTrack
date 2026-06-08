import '../../../../core/network/api_client.dart';
import '../models/tracking_dto.dart';

class TrackingRemoteDataSource {
  final ApiClient _apiClient;

  TrackingRemoteDataSource(this._apiClient);

  Future<LocationRecordResponse> recordLocation(RecordLocationRequest request) async {
    final response = await _apiClient.post(
      'tracking/location',
      data: request.toJson(),
    );
    return LocationRecordResponse.fromJson(response.data['data']);
  }

  Future<LastKnownLocationResponse> getLastKnownLocation(String employeeId) async {
    final response = await _apiClient.get('tracking/live/$employeeId');
    return LastKnownLocationResponse.fromJson(response.data['data']);
  }

  Future<DailyRouteResponse> getDailyRoute(String employeeId, {String? date}) async {
    final queryParameters = date != null ? {'date': date} : null;
    final response = await _apiClient.get(
      'tracking/history/$employeeId',
      queryParameters: queryParameters,
    );
    return DailyRouteResponse.fromJson(response.data['data']);
  }

  Future<DistanceResponse> getDailyDistance(String employeeId, {String? date}) async {
    final queryParameters = date != null ? {'date': date} : null;
    final response = await _apiClient.get(
      'tracking/distance/$employeeId',
      queryParameters: queryParameters,
    );
    return DistanceResponse.fromJson(response.data['data']);
  }

  Future<GpsHealthResponse> getGpsHealthStatus(String employeeId, {String? date}) async {
    final queryParameters = date != null ? {'date': date} : null;
    final response = await _apiClient.get(
      'tracking/health/$employeeId',
      queryParameters: queryParameters,
    );
    return GpsHealthResponse.fromJson(response.data['data']);
  }
}
