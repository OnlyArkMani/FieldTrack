import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_response_parser.dart';
import '../models/employee_models.dart';

final employeeRemoteDataSourceProvider = Provider<EmployeeRemoteDataSource>((ref) {
  return EmployeeRemoteDataSource(ref.watch(apiClientProvider));
});

class EmployeeRemoteDataSource {
  final ApiClient _apiClient;

  EmployeeRemoteDataSource(this._apiClient);

  Future<ApiResponseParser<EmployeeResponse>> getEmployee(String id) async {
    return _apiClient.get<EmployeeResponse>(
      'employees/$id',
      fromJsonT: (json) => EmployeeResponse.fromJson(json as Map<String, dynamic>),
    );
  }
}
