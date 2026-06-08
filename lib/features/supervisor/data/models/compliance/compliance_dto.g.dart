// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'compliance_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ComplianceSnapshotImpl _$$ComplianceSnapshotImplFromJson(
  Map<String, dynamic> json,
) => _$ComplianceSnapshotImpl(
  overallScore: (json['overallScore'] as num).toDouble(),
  activeViolations: (json['activeViolations'] as num).toInt(),
  resolvedToday: (json['resolvedToday'] as num).toInt(),
);

Map<String, dynamic> _$$ComplianceSnapshotImplToJson(
  _$ComplianceSnapshotImpl instance,
) => <String, dynamic>{
  'overallScore': instance.overallScore,
  'activeViolations': instance.activeViolations,
  'resolvedToday': instance.resolvedToday,
};

_$ComplianceViolationImpl _$$ComplianceViolationImplFromJson(
  Map<String, dynamic> json,
) => _$ComplianceViolationImpl(
  id: json['id'] as String,
  type: json['type'] as String,
  description: json['description'] as String,
  employeeId: json['employeeId'] as String,
  siteId: json['siteId'] as String,
  timestamp: json['timestamp'] as String,
  status: json['status'] as String,
  severity: json['severity'] as String,
);

Map<String, dynamic> _$$ComplianceViolationImplToJson(
  _$ComplianceViolationImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'type': instance.type,
  'description': instance.description,
  'employeeId': instance.employeeId,
  'siteId': instance.siteId,
  'timestamp': instance.timestamp,
  'status': instance.status,
  'severity': instance.severity,
};
