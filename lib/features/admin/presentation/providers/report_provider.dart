import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/repositories/report_repository.dart';
import '../../data/datasources/report_remote_data_source.dart';

import '../../data/models/report_dto.dart';

part 'report_provider.g.dart';

@riverpod
ReportRepository reportRepository(ReportRepositoryRef ref) {
  return ReportRepository(
    ReportRemoteDataSource(ref.watch(reportRemoteDataSourceProvider)),
  );
}

@riverpod
Future<AttendanceReportDto> attendanceReport(AttendanceReportRef ref) {
  return ref.watch(reportRepositoryProvider).getAttendanceReport();
}

@riverpod
Future<ComplianceReportDto> complianceReport(ComplianceReportRef ref) {
  return ref.watch(reportRepositoryProvider).getComplianceReport();
}

@riverpod
Future<List<TeamPerformanceReportDto>> teamPerformance(TeamPerformanceRef ref) {
  return ref.watch(reportRepositoryProvider).getTeamPerformance();
}
