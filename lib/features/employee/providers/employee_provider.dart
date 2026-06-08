import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'employee_repository.dart';
import '../models/employee_models.dart';

// Requires an ID to be passed in, so we use family
final employeeProfileProvider = StateNotifierProvider.family<EmployeeProfileNotifier, AsyncValue<EmployeeResponse>, String>((ref, id) {
  return EmployeeProfileNotifier(ref.watch(employeeRepositoryProvider), id);
});

class EmployeeProfileNotifier extends StateNotifier<AsyncValue<EmployeeResponse>> {
  final EmployeeRepository _repository;
  final String employeeId;

  EmployeeProfileNotifier(this._repository, this.employeeId) : super(const AsyncValue.loading()) {
    fetchProfile();
  }

  Future<void> fetchProfile() async {
    state = const AsyncValue.loading();
    try {
      final response = await _repository.getEmployee(employeeId);
      if (response.success && response.data != null) {
        state = AsyncValue.data(response.data!);
      } else {
        state = AsyncValue.error(response.message, StackTrace.current);
      }
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
