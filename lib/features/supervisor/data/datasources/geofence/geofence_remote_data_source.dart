import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/network/api_client.dart';
import '../../../../../core/network/api_response_parser.dart';
import '../../models/geofence/geofence_dto.dart';

final geofenceRemoteDataSourceProvider = Provider<GeofenceRemoteDataSource>((ref) {
  return GeofenceRemoteDataSource(ref.watch(apiClientProvider));
});

class GeofenceRemoteDataSource {
  final ApiClient _apiClient;
  GeofenceRemoteDataSource(this._apiClient);

  Future<ApiResponseParser<List<GeofenceDto>>> getGeofences() async {
    return _apiClient.get<List<GeofenceDto>>(
      'geofences',
      fromJsonT: (json) => (json as List).map((e) => GeofenceDto.fromJson(e)).toList(),
    );
  }

  Future<ApiResponseParser<GeofenceDto>> getGeofence(String id) async {
    return _apiClient.get<GeofenceDto>(
      'geofences/$id',
      fromJsonT: (json) => GeofenceDto.fromJson(json as Map<String, dynamic>),
    );
  }
}
