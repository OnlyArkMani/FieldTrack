// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AttendanceReportDtoImpl _$$AttendanceReportDtoImplFromJson(
  Map<String, dynamic> json,
) => _$AttendanceReportDtoImpl(
  totalEmployees: (json['totalEmployees'] as num).toInt(),
  present: (json['present'] as num).toInt(),
  absent: (json['absent'] as num).toInt(),
  late: (json['late'] as num).toInt(),
  attendanceRate: (json['attendanceRate'] as num).toDouble(),
);

Map<String, dynamic> _$$AttendanceReportDtoImplToJson(
  _$AttendanceReportDtoImpl instance,
) => <String, dynamic>{
  'totalEmployees': instance.totalEmployees,
  'present': instance.present,
  'absent': instance.absent,
  'late': instance.late,
  'attendanceRate': instance.attendanceRate,
};

_$ComplianceReportDtoImpl _$$ComplianceReportDtoImplFromJson(
  Map<String, dynamic> json,
) => _$ComplianceReportDtoImpl(
  complianceScore: (json['complianceScore'] as num).toDouble(),
  totalViolations: (json['totalViolations'] as num).toInt(),
  resolvedViolations: (json['resolvedViolations'] as num).toInt(),
);

Map<String, dynamic> _$$ComplianceReportDtoImplToJson(
  _$ComplianceReportDtoImpl instance,
) => <String, dynamic>{
  'complianceScore': instance.complianceScore,
  'totalViolations': instance.totalViolations,
  'resolvedViolations': instance.resolvedViolations,
};

_$TeamPerformanceReportDtoImpl _$$TeamPerformanceReportDtoImplFromJson(
  Map<String, dynamic> json,
) => _$TeamPerformanceReportDtoImpl(
  teamId: json['teamId'] as String,
  teamName: json['teamName'] as String,
  productivityScore: (json['productivityScore'] as num).toDouble(),
  tasksCompleted: (json['tasksCompleted'] as num).toInt(),
  totalTasks: (json['totalTasks'] as num).toInt(),
);

Map<String, dynamic> _$$TeamPerformanceReportDtoImplToJson(
  _$TeamPerformanceReportDtoImpl instance,
) => <String, dynamic>{
  'teamId': instance.teamId,
  'teamName': instance.teamName,
  'productivityScore': instance.productivityScore,
  'tasksCompleted': instance.tasksCompleted,
  'totalTasks': instance.totalTasks,
};
