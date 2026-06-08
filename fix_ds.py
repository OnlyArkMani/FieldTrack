import os

base = 'C:/Projects/FieldTrack/lib/features/'

# Supervisor
with open(base + 'supervisor/data/datasources/supervisor_remote_data_source.dart', 'w') as f:
    f.write('''import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_response_parser.dart';
import '../models/supervisor_dto.dart';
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
''')

# Compliance
with open(base + 'supervisor/data/datasources/compliance/compliance_remote_data_source.dart', 'w') as f:
    f.write('''import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/network/api_client.dart';
import '../../../../../core/network/api_response_parser.dart';
import '../models/compliance/compliance_dto.dart';

final complianceRemoteDataSourceProvider = Provider<ComplianceRemoteDataSource>((ref) {
  return ComplianceRemoteDataSource(ref.watch(apiClientProvider));
});

class ComplianceRemoteDataSource {
  final ApiClient _apiClient;
  ComplianceRemoteDataSource(this._apiClient);

  Future<ApiResponseParser<ComplianceSnapshot>> getSnapshot() async {
    return _apiClient.get<ComplianceSnapshot>(
      'compliance/snapshots',
      fromJsonT: (json) => ComplianceSnapshot.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<ApiResponseParser<List<ComplianceViolation>>> getViolations() async {
    return _apiClient.get<List<ComplianceViolation>>(
      'compliance/violations',
      fromJsonT: (json) => (json as List).map((e) => ComplianceViolation.fromJson(e)).toList(),
    );
  }

  Future<ApiResponseParser<ComplianceViolation>> getViolationDetail(String id) async {
    return _apiClient.get<ComplianceViolation>(
      'compliance/violations/$id',
      fromJsonT: (json) => ComplianceViolation.fromJson(json as Map<String, dynamic>),
    );
  }
}
''')

# Geofence
with open(base + 'supervisor/data/datasources/geofence/geofence_remote_data_source.dart', 'w') as f:
    f.write('''import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/network/api_client.dart';
import '../../../../../core/network/api_response_parser.dart';
import '../models/geofence/geofence_dto.dart';

final geofenceRemoteDataSourceProvider = Provider<GeofenceRemoteDataSource>((ref) {
  return GeofenceRemoteDataSource(ref.watch(apiClientProvider));
});

class GeofenceRemoteDataSource {
  final ApiClient _apiClient;
  GeofenceRemoteDataSource(this._apiClient);

  Future<ApiResponseParser<List<GeofenceDto>>> getGeofences() async {
    return _apiClient.get<List<GeofenceDto>>(
      'geofences',
      fromJsonT: (json) => (json as List).map((e) => GeofenceDto.fromJson(e)).toList(),
    );
  }

  Future<ApiResponseParser<GeofenceDto>> getGeofence(String id) async {
    return _apiClient.get<GeofenceDto>(
      'geofences/$id',
      fromJsonT: (json) => GeofenceDto.fromJson(json as Map<String, dynamic>),
    );
  }
}
''')

# Admin Reports
with open(base + 'admin/data/datasources/report_remote_data_source.dart', 'w') as f:
    f.write('''import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_response_parser.dart';
import '../models/report_dto.dart';

final reportRemoteDataSourceProvider = Provider<ReportRemoteDataSource>((ref) {
  return ReportRemoteDataSource(ref.watch(apiClientProvider));
});

class ReportRemoteDataSource {
  final ApiClient _apiClient;
  ReportRemoteDataSource(this._apiClient);

  Future<ApiResponseParser<AttendanceReportDto>> getAttendanceReport() async {
    return _apiClient.get<AttendanceReportDto>(
      'reports/attendance',
      fromJsonT: (json) => AttendanceReportDto.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<ApiResponseParser<ComplianceReportDto>> getComplianceReport() async {
    return _apiClient.get<ComplianceReportDto>(
      'reports/compliance',
      fromJsonT: (json) => ComplianceReportDto.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<ApiResponseParser<List<TeamPerformanceReportDto>>> getTeamPerformance() async {
    return _apiClient.get<List<TeamPerformanceReportDto>>(
      'reports/team-performance',
      fromJsonT: (json) => (json as List).map((e) => TeamPerformanceReportDto.fromJson(e)).toList(),
    );
  }
}
''')

# Also fix the providers to use the regular provider instead of dioProvider
files = [
    (base + 'supervisor/presentation/providers/supervisor_provider.dart', 'supervisorRemoteDataSourceProvider'),
    (base + 'supervisor/presentation/providers/compliance/compliance_provider.dart', 'complianceRemoteDataSourceProvider'),
    (base + 'supervisor/presentation/providers/geofence/geofence_provider.dart', 'geofenceRemoteDataSourceProvider'),
    (base + 'admin/presentation/providers/report_provider.dart', 'reportRemoteDataSourceProvider'),
]

for file, ds_provider in files:
    with open(file, 'r') as f:
        content = f.read()
    content = content.replace("import '../../../../core/network/dio_provider.dart';", "")
    content = content.replace("import '../../../../../core/network/dio_provider.dart';", "")
    content = content.replace('ref.watch(dioProvider)', f'ref.watch({ds_provider})')
    with open(file, 'w') as f:
        f.write(content)

print('Updated Data Sources.')
