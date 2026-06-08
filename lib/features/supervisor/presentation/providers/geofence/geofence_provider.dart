import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../domain/repositories/geofence/geofence_repository.dart';
import '../../../data/datasources/geofence/geofence_remote_data_source.dart';

import '../../../data/models/geofence/geofence_dto.dart';

part 'geofence_provider.g.dart';

@riverpod
GeofenceRepository geofenceRepository(GeofenceRepositoryRef ref) {
  return GeofenceRepository(
    GeofenceRemoteDataSource(ref.watch(geofenceRemoteDataSourceProvider)),
  );
}

@riverpod
Future<List<GeofenceDto>> geofences(GeofencesRef ref) {
  return ref.watch(geofenceRepositoryProvider).getGeofences();
}

@riverpod
Future<GeofenceDto> geofenceDetail(GeofenceDetailRef ref, String id) {
  return ref.watch(geofenceRepositoryProvider).getGeofence(id);
}
