import 'package:freezed_annotation/freezed_annotation.dart';

part 'compliance_dto.freezed.dart';
part 'compliance_dto.g.dart';

@freezed
class ComplianceSnapshot with _$ComplianceSnapshot {
  const factory ComplianceSnapshot({
    required double overallScore,
    required int activeViolations,
    required int resolvedToday,
  }) = _ComplianceSnapshot;

  factory ComplianceSnapshot.fromJson(Map<String, dynamic> json) => _$ComplianceSnapshotFromJson(json);
}

@freezed
class ComplianceViolation with _$ComplianceViolation {
  const factory ComplianceViolation({
    required String id,
    required String type,
    required String description,
    required String employeeId,
    required String siteId,
    required String timestamp,
    required String status,
    required String severity,
  }) = _ComplianceViolation;

  factory ComplianceViolation.fromJson(Map<String, dynamic> json) => _$ComplianceViolationFromJson(json);
}
