import 'package:freezed_annotation/freezed_annotation.dart';

part 'report_dto.freezed.dart';
part 'report_dto.g.dart';

@freezed
class AttendanceReportDto with _$AttendanceReportDto {
  const factory AttendanceReportDto({
    required int totalEmployees,
    required int present,
    required int absent,
    required int late,
    required double attendanceRate,
  }) = _AttendanceReportDto;

  factory AttendanceReportDto.fromJson(Map<String, dynamic> json) => _$AttendanceReportDtoFromJson(json);
}

@freezed
class ComplianceReportDto with _$ComplianceReportDto {
  const factory ComplianceReportDto({
    required double complianceScore,
    required int totalViolations,
    required int resolvedViolations,
  }) = _ComplianceReportDto;

  factory ComplianceReportDto.fromJson(Map<String, dynamic> json) => _$ComplianceReportDtoFromJson(json);
}

@freezed
class TeamPerformanceReportDto with _$TeamPerformanceReportDto {
  const factory TeamPerformanceReportDto({
    required String teamId,
    required String teamName,
    required double productivityScore,
    required int tasksCompleted,
    required int totalTasks,
  }) = _TeamPerformanceReportDto;

  factory TeamPerformanceReportDto.fromJson(Map<String, dynamic> json) => _$TeamPerformanceReportDtoFromJson(json);
}
