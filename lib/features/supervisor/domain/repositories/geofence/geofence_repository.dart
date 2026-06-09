import '../../../data/datasources/geofence/geofence_remote_data_source.dart';
import '../../../data/models/geofence/geofence_dto.dart';

class GeofenceRepository {
  final GeofenceRemoteDataSource _api;
  GeofenceRepository(this._api);

  Future<List<GeofenceDto>> getGeofences() async {
    final response = await _api.getGeofences();
    if (!response.success) throw Exception(response.message);
    return response.data ?? [];
  }

  Future<GeofenceDto> getGeofence(String id) async {
    final response = await _api.getGeofence(id);
    if (!response.success) throw Exception(response.message);
    return response.data!;
  }
}
