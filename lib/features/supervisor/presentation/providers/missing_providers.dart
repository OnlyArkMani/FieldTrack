import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/compliance/compliance_remote_data_source.dart';
import '../../data/datasources/supervisor_remote_data_source.dart';
import '../../data/models/compliance/compliance_dto.dart' hide ComplianceSnapshot;
import '../../../../shared/models/employee_model.dart';
import '../../../../core/constants/app_colors.dart';

// ─── Geofence Providers ────────────────────────────────────────────────────────
// Returns domain GeofenceModel list. DTO→Domain mapping pending backend integration.
final geofencesProvider = FutureProvider<List<GeofenceModel>>((ref) async {
  return <GeofenceModel>[];
});

// ─── Compliance Providers ──────────────────────────────────────────────────────
// Returns domain ComplianceSnapshot. DTO→Domain mapping pending backend integration.
final complianceSnapshotProvider = FutureProvider<ComplianceSnapshot>((ref) async {
  return const ComplianceSnapshot(
    totalTracked: 0,
    overallRate: 0,
    insideSite: 0,
    outsideSite: 0,
    gpsDisabled: 0,
    lowBattery: 0,
    noCheckIn: 0,
    violationsToday: 0,
    violationsThisWeek: 0,
    resolvedToday: 0,
  );
});

final complianceViolationsProvider =
    FutureProvider<List<ViolationModel>>((ref) async {
  return <ViolationModel>[];
});

// ─── Team Member Providers ─────────────────────────────────────────────────────
final teamMembersProvider =
    FutureProvider.family<List<EmployeeModel>, String>((ref, teamId) async {
  return <EmployeeModel>[];
});

final employeeDetailsProvider =
    FutureProvider.family<EmployeeModel, String>((ref, employeeId) async {
  return const EmployeeModel(
    id: '1',
    name: 'Test',
    role: 'Role',
    team: 'Team',
    avatarInitials: 'TT',
    avatarColor: Color(0xFF000000),
    status: EmployeeStatus.active,
    lastSeen: '10m',
    attendancePercent: 100,
    hoursToday: 8,
    tasksCompleted: 2,
    checkInTime: '09:00',
    isCheckedIn: true,
    batteryPercent: 100,
    gpsEnabled: true,
  );
});
