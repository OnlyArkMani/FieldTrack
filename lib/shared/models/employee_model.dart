import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class EmployeeModel {
  final String id;
  final String name;
  final String role;
  final String team;
  final String avatarInitials;
  final Color avatarColor;
  final EmployeeStatus status;
  final String? currentLocation;
  final String? assignedSite;
  final String lastSeen;
  final double attendancePercent;
  final int hoursToday;
  final int tasksCompleted;
  final String checkInTime;
  final String? checkOutTime;
  final bool isCheckedIn;
  final int batteryPercent;
  final bool gpsEnabled;

  const EmployeeModel({
    required this.id,
    required this.name,
    required this.role,
    required this.team,
    required this.avatarInitials,
    required this.avatarColor,
    required this.status,
    this.currentLocation,
    this.assignedSite,
    required this.lastSeen,
    required this.attendancePercent,
    required this.hoursToday,
    required this.tasksCompleted,
    required this.checkInTime,
    this.checkOutTime,
    required this.isCheckedIn,
    required this.batteryPercent,
    required this.gpsEnabled,
  });
}

class TaskModel {
  final String id;
  final String title;
  final String site;
  final String dueTime;
  final TaskPriority priority;
  final TaskStatus status;
  final String? description;
  final List<String> checklist;

  const TaskModel({
    required this.id,
    required this.title,
    required this.site,
    required this.dueTime,
    required this.priority,
    required this.status,
    this.description,
    this.checklist = const [],
  });
}

enum TaskPriority { high, medium, low }
enum TaskStatus { pending, inProgress, completed, overdue }

class AttendanceModel {
  final String employeeId;
  final String employeeName;
  final String avatarInitials;
  final Color avatarColor;
  final String date;
  final String? checkIn;
  final String? checkOut;
  final String duration;
  final AttendanceStatus status;

  const AttendanceModel({
    required this.employeeId,
    required this.employeeName,
    required this.avatarInitials,
    required this.avatarColor,
    required this.date,
    this.checkIn,
    this.checkOut,
    required this.duration,
    required this.status,
  });
}

enum AttendanceStatus { onTime, late, absent, halfDay, onLeave }

class RouteEventModel {
  final String time;
  final String event;
  final String location;
  final RouteEventType type;

  const RouteEventModel({
    required this.time,
    required this.event,
    required this.location,
    required this.type,
  });
}

enum RouteEventType { checkIn, checkOut, siteArrival, siteDeparture, breakStart, breakEnd, breach }

class AlertModel {
  final String id;
  final String title;
  final String body;
  final AlertType type;
  final String timestamp;
  final String? employeeName;
  final String? employeeInitials;
  final Color? employeeColor;
  final bool isRead;
  final bool requiresAction;

  const AlertModel({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    required this.timestamp,
    this.employeeName,
    this.employeeInitials,
    this.employeeColor,
    required this.isRead,
    this.requiresAction = false,
  });
}

enum AlertType {
  geofenceEntry,
  geofenceBreach,
  checkIn,
  noCheckIn,
  lowBattery,
  gpsOff,
  taskComplete,
  manualRequest,
  system,
}

enum SiteType { warehouse, farm, biomassSite, collectionCenter, office }

extension SiteTypeExtension on SiteType {
  String get label {
    switch (this) {
      case SiteType.warehouse:       return 'Warehouse';
      case SiteType.farm:            return 'Farm';
      case SiteType.biomassSite:     return 'Biomass Site';
      case SiteType.collectionCenter:return 'Collection Center';
      case SiteType.office:          return 'Office';
    }
  }
}

class SiteModel {
  final String id;
  final String name;
  final String description;
  final String address;
  final SiteType type;
  final int currentEmployees;
  final int totalAssigned;
  final List<String> assignedEmployeeIds;
  final int openTasks;
  final int completedTasks;
  final String lastVisit;
  final bool isActive;
  final bool geofenceEnabled;
  final double geofenceRadiusMeters;
  final double complianceRate;      // 0–100
  final int breachesToday;
  final int breachesThisWeek;
  final String contactName;
  final String contactPhone;
  final String shiftStart;
  final String shiftEnd;

  const SiteModel({
    required this.id,
    required this.name,
    required this.description,
    required this.address,
    required this.type,
    required this.currentEmployees,
    required this.totalAssigned,
    required this.assignedEmployeeIds,
    required this.openTasks,
    required this.completedTasks,
    required this.lastVisit,
    required this.isActive,
    required this.geofenceEnabled,
    required this.geofenceRadiusMeters,
    required this.complianceRate,
    required this.breachesToday,
    required this.breachesThisWeek,
    required this.contactName,
    required this.contactPhone,
    required this.shiftStart,
    required this.shiftEnd,
  });
}

class GeofenceSiteEvent {
  final String time;
  final String employeeName;
  final String employeeInitials;
  final Color employeeColor;
  final String zone;
  final bool isEntry;
  final bool isBreach;

  const GeofenceSiteEvent({
    required this.time,
    required this.employeeName,
    required this.employeeInitials,
    required this.employeeColor,
    required this.zone,
    required this.isEntry,
    this.isBreach = false,
  });
}

// ─── Geofence Management ───────────────────────────────────────────────────

enum GeofenceShape { circle, polygon }

class GeofenceModel {
  final String id;
  final String name;
  final String siteId;
  final String siteName;
  final GeofenceShape shape;
  final double radiusMeters;
  final bool isActive;
  final List<String> assignedEmployeeIds;
  final double complianceRate;
  final int violationsToday;
  final int violationsThisWeek;
  final int violationsThisMonth;
  final String lastBreach;       // '—' if none
  final Color color;
  final String description;

  const GeofenceModel({
    required this.id,
    required this.name,
    required this.siteId,
    required this.siteName,
    required this.shape,
    required this.radiusMeters,
    required this.isActive,
    required this.assignedEmployeeIds,
    required this.complianceRate,
    required this.violationsToday,
    required this.violationsThisWeek,
    required this.violationsThisMonth,
    required this.lastBreach,
    required this.color,
    required this.description,
  });
}

// ─── Violation / Compliance ─────────────────────────────────────────────────

enum ViolationType { geofenceBreach, noCheckIn, gpsDisabled, lowBattery, outsideSite }

extension ViolationTypeExtension on ViolationType {
  String get label {
    switch (this) {
      case ViolationType.geofenceBreach: return 'Geofence Breach';
      case ViolationType.noCheckIn:      return 'No Check-In';
      case ViolationType.gpsDisabled:    return 'GPS Disabled';
      case ViolationType.lowBattery:     return 'Low Battery';
      case ViolationType.outsideSite:    return 'Outside Site';
    }
  }

  Color get color {
    switch (this) {
      case ViolationType.geofenceBreach: return const Color(0xFFF43F5E);
      case ViolationType.noCheckIn:      return const Color(0xFFEF4444);
      case ViolationType.gpsDisabled:    return const Color(0xFF8B5CF6);
      case ViolationType.lowBattery:     return const Color(0xFFF59E0B);
      case ViolationType.outsideSite:    return const Color(0xFFEF4444);
    }
  }
}

class ViolationModel {
  final String id;
  final String geofenceId;
  final String geofenceName;
  final String siteName;
  final String employeeId;
  final String employeeName;
  final String employeeInitials;
  final Color employeeColor;
  final String employeeRole;
  final ViolationType type;
  final String timestamp;
  final String durationOutside;  // '—' if ongoing
  final bool isResolved;
  final bool requiresAction;
  final String? notes;

  const ViolationModel({
    required this.id,
    required this.geofenceId,
    required this.geofenceName,
    required this.siteName,
    required this.employeeId,
    required this.employeeName,
    required this.employeeInitials,
    required this.employeeColor,
    required this.employeeRole,
    required this.type,
    required this.timestamp,
    required this.durationOutside,
    required this.isResolved,
    required this.requiresAction,
    this.notes,
  });
}

// ─── Compliance Snapshot ─────────────────────────────────────────────────────

class ComplianceSnapshot {
  final int totalTracked;
  final int insideSite;
  final int outsideSite;
  final int gpsDisabled;
  final int lowBattery;
  final int noCheckIn;
  final double overallRate;      // 0–100
  final int violationsToday;
  final int violationsThisWeek;
  final int resolvedToday;

  const ComplianceSnapshot({
    required this.totalTracked,
    required this.insideSite,
    required this.outsideSite,
    required this.gpsDisabled,
    required this.lowBattery,
    required this.noCheckIn,
    required this.overallRate,
    required this.violationsToday,
    required this.violationsThisWeek,
    required this.resolvedToday,
  });
}
