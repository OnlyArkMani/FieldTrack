import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_response_parser.dart';
import '../../../../shared/models/employee_model.dart';

final supervisorRemoteDataSourceProvider = Provider<SupervisorRemoteDataSource>((ref) {
  return SupervisorRemoteDataSource(ref.watch(apiClientProvider));
});

class SupervisorRemoteDataSource {
  final ApiClient _apiClient;
  SupervisorRemoteDataSource(this._apiClient);

  Future<ApiResponseParser<List<EmployeeModel>>> getTeamMembers(String teamId) async {
    return _apiClient.get<List<EmployeeModel>>(
      'teams/$teamId/members',
      fromJsonT: (json) => (json as List).map((e) => EmployeeModel.fromJson(e)).toList(),
    );
  }

  Future<ApiResponseParser<EmployeeModel>> getEmployeeDetails(String employeeId) async {
    return _apiClient.get<EmployeeModel>(
      'employees/$employeeId',
      fromJsonT: (json) => EmployeeModel.fromJson(json as Map<String, dynamic>),
    );
  }
}
