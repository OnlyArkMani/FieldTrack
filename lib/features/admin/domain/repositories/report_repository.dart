import '../../data/datasources/report_remote_data_source.dart';
import '../../data/models/report_dto.dart';

class ReportRepository {
  final ReportRemoteDataSource _api;
  ReportRepository(this._api);

  Future<AttendanceReportDto> getAttendanceReport() async {
    final response = await _api.getAttendanceReport();
    if (!response.success) throw Exception(response.message);
    return response.data!;
  }

  Future<ComplianceReportDto> getComplianceReport() async {
    final response = await _api.getComplianceReport();
    if (!response.success) throw Exception(response.message);
    return response.data!;
  }

  Future<List<TeamPerformanceReportDto>> getTeamPerformance() async {
    final response = await _api.getTeamPerformance();
    if (!response.success) throw Exception(response.message);
    return response.data ?? [];
  }
}
