import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_client.dart';
import '../../data/datasources/tracking_remote_data_source.dart';
import '../../domain/repositories/tracking_repository.dart';
import '../../data/models/tracking_dto.dart';

final trackingRemoteDataSourceProvider = Provider<TrackingRemoteDataSource>((ref) {
  final apiClient = ref.watch(apiClientProvider);
  return TrackingRemoteDataSource(apiClient);
});

final trackingRepositoryProvider = Provider<TrackingRepository>((ref) {
  final remoteDataSource = ref.watch(trackingRemoteDataSourceProvider);
  return TrackingRepository(remoteDataSource);
});

final lastKnownLocationProvider = FutureProvider.family<LastKnownLocationResponse, String>((ref, employeeId) {
  final repository = ref.watch(trackingRepositoryProvider);
  return repository.getLastKnownLocation(employeeId);
});

final dailyRouteProvider = FutureProvider.family<DailyRouteResponse, ({String employeeId, String? date})>((ref, args) {
  final repository = ref.watch(trackingRepositoryProvider);
  return repository.getDailyRoute(args.employeeId, date: args.date);
});

final dailyDistanceProvider = FutureProvider.family<DistanceResponse, ({String employeeId, String? date})>((ref, args) {
  final repository = ref.watch(trackingRepositoryProvider);
  return repository.getDailyDistance(args.employeeId, date: args.date);
});

final gpsHealthProvider = FutureProvider.family<GpsHealthResponse, ({String employeeId, String? date})>((ref, args) {
  final repository = ref.watch(trackingRepositoryProvider);
  return repository.getGpsHealthStatus(args.employeeId, date: args.date);
});

class TrackingNotifier extends StateNotifier<AsyncValue<void>> {
  final TrackingRepository _repository;

  TrackingNotifier(this._repository) : super(const AsyncValue.data(null));

  Future<void> recordLocation(RecordLocationRequest request) async {
    state = const AsyncValue.loading();
    try {
      await _repository.recordLocation(request);
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

final trackingNotifierProvider = StateNotifierProvider<TrackingNotifier, AsyncValue<void>>((ref) {
  return TrackingNotifier(ref.watch(trackingRepositoryProvider));
});
