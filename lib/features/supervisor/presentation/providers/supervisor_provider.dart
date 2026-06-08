import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/repositories/supervisor_repository.dart';
import '../../data/datasources/supervisor_remote_data_source.dart';

import '../../../../shared/models/employee_model.dart';

part 'supervisor_provider.g.dart';

@riverpod
SupervisorRepository supervisorRepository(SupervisorRepositoryRef ref) {
  return SupervisorRepository(
    SupervisorRemoteDataSource(ref.watch(supervisorRemoteDataSourceProvider)),
  );
}

@riverpod
Future<List<EmployeeModel>> teamMembers(TeamMembersRef ref, String teamId) {
  return ref.watch(supervisorRepositoryProvider).getTeamMembers(teamId);
}

@riverpod
Future<EmployeeModel> employeeDetails(EmployeeDetailsRef ref, String employeeId) {
  return ref.watch(supervisorRepositoryProvider).getEmployeeDetails(employeeId);
}
