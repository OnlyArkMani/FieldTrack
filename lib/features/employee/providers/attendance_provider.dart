import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'attendance_repository.dart';
import '../models/attendance_models.dart';

final attendanceProvider = StateNotifierProvider<AttendanceNotifier, AsyncValue<ShiftResponse?>>((ref) {
  return AttendanceNotifier(ref.watch(attendanceRepositoryProvider));
});

class AttendanceNotifier extends StateNotifier<AsyncValue<ShiftResponse?>> {
  final AttendanceRepository _repository;

  AttendanceNotifier(this._repository) : super(const AsyncValue.loading()) {
    fetchTodayShift();
  }

  Future<void> fetchTodayShift() async {
    state = const AsyncValue.loading();
    try {
      final response = await _repository.getTodayShift();
      if (response.success && response.data != null) {
        state = AsyncValue.data(response.data);
      } else {
        state = const AsyncValue.data(null);
      }
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<bool> checkIn({String? siteId, double? lat, double? lng, String? notes}) async {
    if (state.valueOrNull != null && state.valueOrNull!.checkInTime != null) {
      return false; // Prevent double check-in
    }
    try {
      final request = CheckInRequest(siteId: siteId, latitude: lat, longitude: lng, notes: notes);
      final response = await _repository.checkIn(request);
      if (response.success && response.data != null) {
        state = AsyncValue.data(response.data);
        return true;
      }
    } catch (e) {
      // suppress
    }
    return false;
  }

  Future<bool> checkOut({double? lat, double? lng, String? notes}) async {
    try {
      final request = CheckOutRequest(latitude: lat, longitude: lng, notes: notes);
      final response = await _repository.checkOut(request);
      if (response.success && response.data != null) {
        state = AsyncValue.data(response.data);
        return true;
      }
    } catch (e) {
      // suppress
    }
    return false;
  }

  Future<bool> startBreak() async {
    try {
      final response = await _repository.startBreak();
      if (response.success && response.data != null) {
        state = AsyncValue.data(response.data);
        return true;
      }
    } catch (e) {
      // suppress
    }
    return false;
  }

  Future<bool> endBreak() async {
    try {
      final response = await _repository.endBreak();
      if (response.success && response.data != null) {
        state = AsyncValue.data(response.data);
        return true;
      }
    } catch (e) {
      // suppress
    }
    return false;
  }
}
