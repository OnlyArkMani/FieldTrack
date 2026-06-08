import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_response_parser.dart';
import '../models/employee_models.dart';
import 'employee_remote_data_source.dart';

final employeeRepositoryProvider = Provider<EmployeeRepository>((ref) {
  return EmployeeRepository(ref.watch(employeeRemoteDataSourceProvider));
});

class EmployeeRepository {
  final EmployeeRemoteDataSource _remoteDataSource;

  EmployeeRepository(this._remoteDataSource);

  Future<ApiResponseParser<EmployeeResponse>> getEmployee(String id) async {
    return _remoteDataSource.getEmployee(id);
  }
}
