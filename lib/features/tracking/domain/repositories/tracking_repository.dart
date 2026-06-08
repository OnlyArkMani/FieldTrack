import '../../data/datasources/tracking_remote_data_source.dart';
import '../../data/models/tracking_dto.dart';

class TrackingRepository {
  final TrackingRemoteDataSource _remoteDataSource;

  TrackingRepository(this._remoteDataSource);

  Future<LocationRecordResponse> recordLocation(RecordLocationRequest request) {
    return _remoteDataSource.recordLocation(request);
  }

  Future<LastKnownLocationResponse> getLastKnownLocation(String employeeId) {
    return _remoteDataSource.getLastKnownLocation(employeeId);
  }

  Future<DailyRouteResponse> getDailyRoute(String employeeId, {String? date}) {
    return _remoteDataSource.getDailyRoute(employeeId, date: date);
  }

  Future<DistanceResponse> getDailyDistance(String employeeId, {String? date}) {
    return _remoteDataSource.getDailyDistance(employeeId, date: date);
  }

  Future<GpsHealthResponse> getGpsHealthStatus(String employeeId, {String? date}) {
    return _remoteDataSource.getGpsHealthStatus(employeeId, date: date);
  }
}
