import '../../data/datasources/supervisor_remote_data_source.dart';
import '../../../../shared/models/employee_model.dart';

class SupervisorRepository {
  final SupervisorRemoteDataSource _api;
  SupervisorRepository(this._api);

  Future<List<EmployeeModel>> getTeamMembers(String teamId) async {
    final response = await _api.getTeamMembers(teamId);
    if (!response.success) throw Exception(response.message);
    return response.data ?? [];
  }

  Future<EmployeeModel> getEmployeeDetails(String employeeId) async {
    final response = await _api.getEmployeeDetails(employeeId);
    if (!response.success) throw Exception(response.message);
    return response.data!;
  }
}
