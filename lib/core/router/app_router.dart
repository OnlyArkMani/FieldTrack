import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/screens/splash_screen.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/providers/auth_provider.dart';
import '../../features/employee/screens/employee_shell.dart';
import '../../features/employee/screens/employee_home_screen.dart';
import '../../features/employee/screens/employee_map_screen.dart';
import '../../features/employee/screens/employee_tasks_screen.dart';
import '../../features/employee/screens/employee_history_screen.dart';
import '../../features/employee/screens/employee_profile_screen.dart';
import '../../features/supervisor/screens/supervisor_shell.dart';
import '../../features/supervisor/screens/supervisor_dashboard_screen.dart';
import '../../features/supervisor/screens/supervisor_map_screen.dart';
import '../../features/supervisor/screens/supervisor_alerts_screen.dart';
import '../../features/supervisor/screens/supervisor_reports_screen.dart';
import '../../features/supervisor/screens/supervisor_employee_detail_screen.dart';
import '../../features/supervisor/screens/site_list_screen.dart';
import '../../features/supervisor/screens/geofence_list_screen.dart';
import '../../features/supervisor/screens/geofence_create_screen.dart';
import '../../features/supervisor/screens/geofence_analytics_screen.dart';
import '../../features/supervisor/screens/compliance_overview_screen.dart';
import '../../features/supervisor/screens/compliance_violation_detail_screen.dart';
import '../../features/supervisor/providers/supervisor_providers.dart';
import '../../features/admin/screens/admin_shell.dart';
import '../../features/admin/screens/admin_overview_screen.dart';
import '../../features/admin/screens/admin_map_screen.dart';
import '../../shared/models/employee_model.dart';
import '../../features/admin/screens/admin_attendance_screen.dart';
import '../../features/admin/screens/admin_team_screen.dart';

// ─── Route Paths ───────────────────────────────────────────────────
abstract class AppRoutes {
  // Auth
  static const splash = '/';
  static const login = '/login';

  // Employee
  static const employeeHome = '/employee';
  static const employeeMap = '/employee/map';
  static const employeeTasks = '/employee/tasks';
  static const employeeHistory = '/employee/history';
  static const employeeProfile = '/employee/profile';

  // Supervisor
  static const supervisorDashboard      = '/supervisor';
  static const supervisorMap            = '/supervisor/map';
  static const supervisorAlerts         = '/supervisor/alerts';
  static const supervisorReports        = '/supervisor/reports';
  static const supervisorEmployeeDetail = '/supervisor/employee/:id';

  // Supervisor — Sites
  static const supervisorSites      = '/supervisor/sites';
  static const supervisorSiteCreate = '/supervisor/sites/create';

  // Supervisor — Geofences
  static const supervisorGeofences      = '/supervisor/geofences';
  static const supervisorGeofenceCreate = '/supervisor/geofences/create';

  // Supervisor — Compliance
  static const supervisorCompliance      = '/supervisor/compliance';
  static const supervisorViolationDetail = '/supervisor/compliance/violations/:id';

  // Admin
  static const adminOverview   = '/admin';
  static const adminMap        = '/admin/map';
  static const adminAttendance = '/admin/attendance';
  static const adminTeam       = '/admin/team';
}

// ─── Routes that do NOT require authentication ──────────────────────
const _publicRoutes = {AppRoutes.splash, AppRoutes.login};

// ─── Router Provider ───────────────────────────────────────────────
final routerProvider = Provider<GoRouter>((ref) {
  // Listen to auth state so the router refreshes on login / logout.
  final authListenable = _AuthStateListenable(ref);

  return GoRouter(
    initialLocation: AppRoutes.splash,
    debugLogDiagnostics: true,
    refreshListenable: authListenable,

    // ── Auth redirect guard ──────────────────────────────────────
    redirect: (context, state) {
      final auth = ref.read(authProvider);
      final isPublic = _publicRoutes.contains(state.matchedLocation);

      // Still initialising — stay on splash
      if (auth.isLoading) {
        return state.matchedLocation == AppRoutes.splash
            ? null
            : AppRoutes.splash;
      }

      // Not authenticated → only allow public routes, redirect splash to login
      if (!auth.isAuthenticated) {
        if (state.matchedLocation == AppRoutes.splash) {
          return AppRoutes.login;
        }
        return isPublic ? null : AppRoutes.login;
      }

      // Authenticated on login/splash → send to role home
      if (isPublic) {
        final role = auth.userRole ?? 'employee';
        if (role == 'admin') return AppRoutes.adminOverview;
        if (role == 'supervisor') return AppRoutes.supervisorDashboard;
        return AppRoutes.employeeHome;
      }

      // Role enforcement — prevent cross-role access
      final role = auth.userRole ?? 'employee';
      final path = state.matchedLocation;
      if (path.startsWith('/admin') && role != 'admin') {
        return AppRoutes.employeeHome;
      }
      if (path.startsWith('/supervisor') && role != 'supervisor' && role != 'admin') {
        return AppRoutes.employeeHome;
      }

      return null; // allow
    },

    routes: [
      // ── Auth ──────────────────────────────────────────────────
      GoRoute(
        path: AppRoutes.splash,
        name: 'splash',
        pageBuilder: (context, state) => _buildPage(const SplashScreen(), state),
      ),
      GoRoute(
        path: AppRoutes.login,
        name: 'login',
        pageBuilder: (context, state) => _buildPage(const LoginScreen(), state),
      ),

      // ── Employee Shell ─────────────────────────────────────────
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            EmployeeShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.employeeHome,
              name: 'employee-home',
              pageBuilder: (context, state) =>
                  _buildPage(const EmployeeHomeScreen(), state),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.employeeMap,
              name: 'employee-map',
              pageBuilder: (context, state) =>
                  _buildPage(const EmployeeMapScreen(), state),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.employeeTasks,
              name: 'employee-tasks',
              pageBuilder: (context, state) =>
                  _buildPage(const EmployeeTasksScreen(), state),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.employeeHistory,
              name: 'employee-history',
              pageBuilder: (context, state) =>
                  _buildPage(const EmployeeHistoryScreen(), state),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.employeeProfile,
              name: 'employee-profile',
              pageBuilder: (context, state) =>
                  _buildPage(const EmployeeProfileScreen(), state),
            ),
          ]),
        ],
      ),

      // ── Supervisor Shell ───────────────────────────────────────
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            SupervisorShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.supervisorDashboard,
              name: 'supervisor-dashboard',
              pageBuilder: (context, state) =>
                  _buildPage(const SupervisorDashboardScreen(), state),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.supervisorMap,
              name: 'supervisor-map',
              pageBuilder: (context, state) =>
                  _buildPage(const SupervisorMapScreen(), state),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.supervisorAlerts,
              name: 'supervisor-alerts',
              pageBuilder: (context, state) =>
                  _buildPage(const SupervisorAlertsScreen(), state),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.supervisorReports,
              name: 'supervisor-reports',
              pageBuilder: (context, state) =>
                  _buildPage(const SupervisorReportsScreen(), state),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.supervisorSites,
              name: 'supervisor-sites-tab',
              pageBuilder: (context, state) =>
                  _buildPage(const SiteListScreen(), state),
            ),
          ]),
        ],
      ),

      // ── Supervisor stand-alone push routes ─────────────────────
      GoRoute(
        path: '/supervisor/employee/:id',
        name: 'supervisor-employee-detail',
        pageBuilder: (context, state) => _buildPage(
          SupervisorEmployeeDetailScreen(
              employeeId: state.pathParameters['id']!),
          state,
        ),
      ),
      GoRoute(
        path: '/supervisor/sites/create',
        name: 'supervisor-site-create',
        pageBuilder: (context, state) =>
            _buildPage(const SiteListScreen(), state),
      ),
      GoRoute(
        path: '/supervisor/geofences',
        name: 'supervisor-geofences',
        pageBuilder: (context, state) =>
            _buildPage(const GeofenceListScreen(), state),
      ),
      GoRoute(
        path: '/supervisor/geofences/create',
        name: 'supervisor-geofence-create',
        pageBuilder: (context, state) =>
            _buildPage(const GeofenceCreateScreen(), state),
      ),
      GoRoute(
        path: '/supervisor/geofences/:id/edit',
        name: 'supervisor-geofence-edit',
        pageBuilder: (context, state) => _buildPage(
          GeofenceCreateScreen(geofenceId: state.pathParameters['id']),
          state,
        ),
      ),
      GoRoute(
        path: '/supervisor/geofences/:id/analytics',
        name: 'supervisor-geofence-analytics',
        pageBuilder: (context, state) {
          // Resolve geofence from provider; fall back to first if not found.
          final id = state.pathParameters['id'] ?? '';
          final geofences =
              ref.read(geofencesProvider).valueOrNull ?? [];
          final geo = geofences.isEmpty
              ? _placeholderGeofence
              : geofences.firstWhere(
                  (g) => g.id == id,
                  orElse: () => geofences.first,
                );
          return _buildPage(GeofenceAnalyticsScreen(geofence: geo), state);
        },
      ),
      GoRoute(
        path: '/supervisor/compliance',
        name: 'supervisor-compliance',
        pageBuilder: (context, state) =>
            _buildPage(const ComplianceOverviewScreen(), state),
      ),
      GoRoute(
        path: '/supervisor/compliance/violations/:id',
        name: 'supervisor-violation-detail',
        pageBuilder: (context, state) => _buildPage(
          ComplianceViolationDetailScreen(
              violationId: state.pathParameters['id']!),
          state,
        ),
      ),

      // ── Admin Shell ────────────────────────────────────────────
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            AdminShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.adminOverview,
              name: 'admin-overview',
              pageBuilder: (context, state) =>
                  _buildPage(const AdminOverviewScreen(), state),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.adminMap,
              name: 'admin-map',
              pageBuilder: (context, state) =>
                  _buildPage(const AdminMapScreen(), state),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.adminAttendance,
              name: 'admin-attendance',
              pageBuilder: (context, state) =>
                  _buildPage(const AdminAttendanceScreen(), state),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.adminTeam,
              name: 'admin-team',
              pageBuilder: (context, state) =>
                  _buildPage(const AdminTeamScreen(), state),
            ),
          ]),
        ],
      ),
    ],

    // ── Error Page ─────────────────────────────────────────────
    errorPageBuilder: (context, state) => MaterialPage(
      child: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              Text('Page not found',
                  style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 8),
              Text(state.error?.message ?? 'Unknown error',
                  style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => context.go(AppRoutes.splash),
                child: const Text('Go Home'),
              ),
            ],
          ),
        ),
      ),
    ),
  );
});

// ─── Auth-state listenable for GoRouter.refreshListenable ──────────
class _AuthStateListenable extends ChangeNotifier {
  _AuthStateListenable(Ref ref) {
    ref.listen<AuthState>(authProvider, (_, __) => notifyListeners());
  }
}

// ─── Placeholder geofence used only when the provider has no data ──
// (prevents a crash in the analytics route before data loads)
final _placeholderGeofence = GeofenceModel(
  id: '',
  name: 'Loading…',
  siteId: '',
  siteName: '',
  shape: GeofenceShape.circle,
  radiusMeters: 100,
  isActive: false,
  assignedEmployeeIds: const [],
  complianceRate: 0,
  violationsToday: 0,
  violationsThisWeek: 0,
  violationsThisMonth: 0,
  lastBreach: '—',
  color: const Color(0xFF6366F1),
  description: '',
);

// ─── Page Transition Helper ────────────────────────────────────────
Page<void> _buildPage(Widget child, GoRouterState state) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curve = CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
      return FadeTransition(
        opacity: curve,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.0, 0.05),
            end: Offset.zero,
          ).animate(curve),
          child: child,
        ),
      );
    },
    transitionDuration: const Duration(milliseconds: 300),
  );
}
