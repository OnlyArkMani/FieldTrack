import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/models/employee_model.dart';
import '../../../core/constants/app_colors.dart';

// ─────────────────────────────────────────────────────────────────────────────
// supervisor_providers.dart
//
// Stub providers that satisfy all supervisor-screen widget-tree references.
// All data is local mock so the app compiles and runs end-to-end while the
// real data layer is built out.  Replace each _load() body with a real
// repository call — provider signatures must not change.
// ─────────────────────────────────────────────────────────────────────────────

// ─── Team Members ────────────────────────────────────────────────────────────

/// Returns the list of EmployeeModel for a given team id.
/// Screens pass 'default-team' as the family argument.
final teamMembersProvider = StateNotifierProvider.family<
    _TeamMembersNotifier, AsyncValue<List<EmployeeModel>>, String>(
  (ref, teamId) => _TeamMembersNotifier(),
);

class _TeamMembersNotifier
    extends StateNotifier<AsyncValue<List<EmployeeModel>>> {
  _TeamMembersNotifier() : super(const AsyncValue.loading()) {
    _load();
  }

  void _load() {
    state = AsyncValue.data(_mockTeam);
  }
}

// ─── Employee Details ─────────────────────────────────────────────────────────

/// Returns a single EmployeeModel by id.
/// Screens pass 'current' when they want the logged-in user's own profile.
final employeeDetailsProvider = StateNotifierProvider.family<
    _EmployeeDetailsNotifier, AsyncValue<EmployeeModel>, String>(
  (ref, id) => _EmployeeDetailsNotifier(id),
);

class _EmployeeDetailsNotifier
    extends StateNotifier<AsyncValue<EmployeeModel>> {
  _EmployeeDetailsNotifier(String id) : super(const AsyncValue.loading()) {
    _load(id);
  }

  void _load(String id) {
    final match = _mockTeam.where((e) => e.id == id).toList();
    if (match.isNotEmpty) {
      state = AsyncValue.data(match.first);
    } else {
      // 'current' or unknown id → fall back to first mock employee
      state = AsyncValue.data(_mockTeam.first);
    }
  }
}

// ─── Geofences ───────────────────────────────────────────────────────────────

final geofencesProvider = StateNotifierProvider<
    _GeofencesNotifier, AsyncValue<List<GeofenceModel>>>(
  (ref) => _GeofencesNotifier(),
);

class _GeofencesNotifier
    extends StateNotifier<AsyncValue<List<GeofenceModel>>> {
  _GeofencesNotifier() : super(const AsyncValue.loading()) {
    _load();
  }

  void _load() {
    state = AsyncValue.data(_mockGeofences);
  }
}

// ─── Compliance Snapshot ──────────────────────────────────────────────────────

final complianceSnapshotProvider = StateNotifierProvider<
    _ComplianceNotifier, AsyncValue<ComplianceSnapshot>>(
  (ref) => _ComplianceNotifier(),
);

class _ComplianceNotifier
    extends StateNotifier<AsyncValue<ComplianceSnapshot>> {
  _ComplianceNotifier() : super(const AsyncValue.loading()) {
    _load();
  }

  void _load() {
    state = const AsyncValue.data(ComplianceSnapshot(
      totalTracked: 12,
      insideSite: 7,
      outsideSite: 2,
      gpsDisabled: 1,
      lowBattery: 1,
      noCheckIn: 1,
      overallRate: 83.3,
      violationsToday: 3,
      violationsThisWeek: 11,
      resolvedToday: 2,
    ));
  }
}

// ─── Violations ──────────────────────────────────────────────────────────────

final violationsProvider = StateNotifierProvider<
    _ViolationsNotifier, AsyncValue<List<ViolationModel>>>(
  (ref) => _ViolationsNotifier(),
);

class _ViolationsNotifier
    extends StateNotifier<AsyncValue<List<ViolationModel>>> {
  _ViolationsNotifier() : super(const AsyncValue.loading()) {
    _load();
  }

  void _load() {
    state = AsyncValue.data(_mockViolations);
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Mock data — replace with real API calls
// ─────────────────────────────────────────────────────────────────────────────

final List<EmployeeModel> _mockTeam = [
  const EmployeeModel(
    id: 'emp-001',
    name: 'Ravi Sharma',
    role: 'Field Operator',
    team: 'default-team',
    avatarInitials: 'RS',
    avatarColor: Color(0xFF6366F1),
    status: EmployeeStatus.active,
    currentLocation: 'Site A — Block 3',
    lastSeen: '2 min ago',
    attendancePercent: 94.0,
    hoursToday: 6,
    tasksCompleted: 3,
    checkInTime: '09:05 AM',
    isCheckedIn: true,
    batteryPercent: 78,
    gpsEnabled: true,
  ),
  const EmployeeModel(
    id: 'emp-002',
    name: 'Priya Nair',
    role: 'Supervisor Assistant',
    team: 'default-team',
    avatarInitials: 'PN',
    avatarColor: Color(0xFF10B981),
    status: EmployeeStatus.active,
    currentLocation: 'Warehouse B',
    lastSeen: '5 min ago',
    attendancePercent: 98.0,
    hoursToday: 7,
    tasksCompleted: 5,
    checkInTime: '08:52 AM',
    isCheckedIn: true,
    batteryPercent: 55,
    gpsEnabled: true,
  ),
  const EmployeeModel(
    id: 'emp-003',
    name: 'Arjun Mehta',
    role: 'Field Operator',
    team: 'default-team',
    avatarInitials: 'AM',
    avatarColor: Color(0xFFF59E0B),
    status: EmployeeStatus.onBreak,
    currentLocation: 'Break Room',
    lastSeen: '12 min ago',
    attendancePercent: 87.0,
    hoursToday: 5,
    tasksCompleted: 2,
    checkInTime: '09:20 AM',
    isCheckedIn: true,
    batteryPercent: 32,
    gpsEnabled: true,
  ),
  const EmployeeModel(
    id: 'emp-004',
    name: 'Deepa Krishnan',
    role: 'Data Entry',
    team: 'default-team',
    avatarInitials: 'DK',
    avatarColor: Color(0xFFEF4444),
    status: EmployeeStatus.offline,
    currentLocation: null,
    lastSeen: '1 hr ago',
    attendancePercent: 72.0,
    hoursToday: 0,
    tasksCompleted: 0,
    checkInTime: '',
    isCheckedIn: false,
    batteryPercent: 10,
    gpsEnabled: false,
  ),
];

final List<GeofenceModel> _mockGeofences = [
  GeofenceModel(
    id: 'geo-001',
    name: 'Main Warehouse Zone',
    siteId: 'site-001',
    siteName: 'Warehouse A — Jamshedpur',
    shape: GeofenceShape.circle,
    radiusMeters: 250,
    isActive: true,
    assignedEmployeeIds: const ['emp-001', 'emp-002'],
    complianceRate: 92.5,
    violationsToday: 1,
    violationsThisWeek: 4,
    violationsThisMonth: 9,
    lastBreach: 'Today 11:32 AM',
    color: const Color(0xFF6366F1),
    description: 'Primary perimeter for Warehouse A loading bay and storage.',
  ),
  GeofenceModel(
    id: 'geo-002',
    name: 'Field Block 3',
    siteId: 'site-002',
    siteName: 'Farm Site B — Block 3',
    shape: GeofenceShape.polygon,
    radiusMeters: 400,
    isActive: true,
    assignedEmployeeIds: const ['emp-003'],
    complianceRate: 76.0,
    violationsToday: 2,
    violationsThisWeek: 8,
    violationsThisMonth: 21,
    lastBreach: 'Today 09:14 AM',
    color: const Color(0xFFF59E0B),
    description: 'Restricted field zone — biomass collection area.',
  ),
  GeofenceModel(
    id: 'geo-003',
    name: 'Office Compound',
    siteId: 'site-003',
    siteName: 'HQ Office — Sector 5',
    shape: GeofenceShape.circle,
    radiusMeters: 100,
    isActive: false,
    assignedEmployeeIds: const ['emp-004'],
    complianceRate: 60.0,
    violationsToday: 0,
    violationsThisWeek: 2,
    violationsThisMonth: 5,
    lastBreach: 'Yesterday 04:45 PM',
    color: const Color(0xFF10B981),
    description: 'Office check-in boundary for administrative staff.',
  ),
];

final List<ViolationModel> _mockViolations = [
  ViolationModel(
    id: 'viol-001',
    geofenceId: 'geo-002',
    geofenceName: 'Field Block 3',
    siteName: 'Farm Site B',
    employeeId: 'emp-003',
    employeeName: 'Arjun Mehta',
    employeeInitials: 'AM',
    employeeColor: const Color(0xFFF59E0B),
    employeeRole: 'Field Operator',
    type: ViolationType.geofenceBreach,
    timestamp: 'Today 09:14 AM',
    durationOutside: '18 min',
    isResolved: false,
    requiresAction: true,
    notes: 'Employee left zone boundary during active shift.',
  ),
  ViolationModel(
    id: 'viol-002',
    geofenceId: 'geo-001',
    geofenceName: 'Main Warehouse Zone',
    siteName: 'Warehouse A',
    employeeId: 'emp-001',
    employeeName: 'Ravi Sharma',
    employeeInitials: 'RS',
    employeeColor: const Color(0xFF6366F1),
    employeeRole: 'Field Operator',
    type: ViolationType.geofenceBreach,
    timestamp: 'Today 11:32 AM',
    durationOutside: '6 min',
    isResolved: true,
    requiresAction: false,
    notes: null,
  ),
  ViolationModel(
    id: 'viol-003',
    geofenceId: 'geo-003',
    geofenceName: 'Office Compound',
    siteName: 'HQ Office',
    employeeId: 'emp-004',
    employeeName: 'Deepa Krishnan',
    employeeInitials: 'DK',
    employeeColor: const Color(0xFFEF4444),
    employeeRole: 'Data Entry',
    type: ViolationType.noCheckIn,
    timestamp: 'Today 08:00 AM',
    durationOutside: '—',
    isResolved: false,
    requiresAction: true,
    notes: 'Employee did not check in at scheduled shift start.',
  ),
];
