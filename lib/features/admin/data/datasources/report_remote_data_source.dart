import 'package:flutter_riverpod/flutter_riverpod.dart';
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
