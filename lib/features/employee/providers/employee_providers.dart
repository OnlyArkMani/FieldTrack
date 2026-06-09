import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/models/employee_model.dart';


// ─── State ────────────────────────────────────────────────────────────────────

// ─── Providers ────────────────────────────────────────────────────────────────


// Monthly stats mock provider
final monthlyStatsProvider = Provider<Map<String, dynamic>>((ref) => {
      'daysPresent': 20,
      'daysAbsent': 1,
      'daysLate': 2,
      'totalHours': 164,
      'avgHoursPerDay': 8.2,
      'tasksCompleted': 47,
      'sitesVisited': 12,
      'distanceCovered': 184.5,
      'attendancePercent': 94.0,
      'onTimePercent': 90.5,
      'weeklyHours': [7.5, 8.0, 6.5, 9.0, 8.5, 0.0, 0.0],
    });

// Notifications provider
final employeeNotificationsProvider =
    Provider<List<AlertModel>>((ref) => <AlertModel>[]);
