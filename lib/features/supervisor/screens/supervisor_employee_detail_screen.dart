import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/models/employee_model.dart';

import '../../../shared/widgets/app_avatar.dart';
import '../../../shared/widgets/status_chip.dart';

// ─── Entry point ─────────────────────────────────────────────────────────────

class SupervisorEmployeeDetailScreen extends ConsumerStatefulWidget {
  final String employeeId;

  const SupervisorEmployeeDetailScreen({
    super.key,
    required this.employeeId,
  });

  @override
  ConsumerState<SupervisorEmployeeDetailScreen> createState() =>
      _SupervisorEmployeeDetailScreenState();
}

class _SupervisorEmployeeDetailScreenState extends ConsumerState<SupervisorEmployeeDetailScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  // Mock per-employee data resolved from id
  late final EmployeeModel employee;
  late final AttendanceModel? attendance;
  late final List<AlertModel> employeeAlerts;
  late final List<TaskModel> employeeTasks;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);

    // Resolve employee — fallback to first member
    final allEmployees = [(ref.watch(employeeDetailsProvider('current')).valueOrNull ?? const EmployeeModel(id: '', name: '', role: '', team: '', avatarInitials: '', avatarColor: Color(0x00000000), status: EmployeeStatus.offline, lastSeen: '', attendancePercent: 0, hoursToday: 0, tasksCompleted: 0, checkInTime: '', isCheckedIn: false, batteryPercent: 0, gpsEnabled: false)), ...(ref.watch(teamMembersProvider('default-team')).valueOrNull ?? [])];
    employee = allEmployees.firstWhere(
      (e) => e.id == widget.employeeId,
      orElse: () => (ref.watch(teamMembersProvider('default-team')).valueOrNull ?? []).first,
    );

    attendance = <dynamic>[].firstWhere(
      (a) => a.employeeId == employee.id,
      orElse: () => <dynamic>[].first,
    );

    employeeAlerts = <dynamic>[]
        .where((a) => a.employeeName == employee.name)
        .toList();

    // Use subset of tasks as mock employee tasks
    employeeTasks = <dynamic>[].take(3).toList();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.gray50,
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          _buildSliverAppBar(isDark, innerBoxIsScrolled),
        ],
        body: TabBarView(
          controller: _tabController,
          children: [
            _OverviewTab(
              employee: employee,
              attendance: attendance,
              isDark: isDark,
            ),
            _ActivityTab(
              employee: employee,
              tasks: employeeTasks,
              isDark: isDark,
            ),
            _AlertsTab(
              alerts: employeeAlerts,
              isDark: isDark,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSliverAppBar(bool isDark, bool innerBoxIsScrolled) {
    final statusColors = AppColors.getStatusColors(employee.status);

    return SliverAppBar(
      expandedHeight: 300,
      pinned: true,
      floating: false,
      backgroundColor: isDark ? AppColors.darkSurface : AppColors.white,
      foregroundColor: isDark ? AppColors.gray50 : AppColors.gray900,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
        onPressed: () => Navigator.of(context).pop(),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_outlined, size: 20),
          tooltip: 'Send Alert',
          onPressed: () => _showPingDialog(context, isDark),
        ),
        IconButton(
          icon: const Icon(Icons.more_vert_rounded, size: 20),
          onPressed: () {},
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        collapseMode: CollapseMode.parallax,
        background: _buildProfileHeader(isDark, statusColors),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(48),
        child: Container(
          color: isDark ? AppColors.darkSurface : AppColors.white,
          child: TabBar(
            controller: _tabController,
            tabs: const [
              Tab(text: 'Overview'),
              Tab(text: 'Activity & Tasks'),
              Tab(text: 'Alerts'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader(bool isDark, dynamic statusColors) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [AppColors.darkSurface, AppColors.darkElevated]
              : [AppColors.white, AppColors.primary50],
        ),
      ),
      padding: const EdgeInsets.fromLTRB(
          AppSpacing.s4, 96, AppSpacing.s4, AppSpacing.s4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppAvatar(
                initials: employee.avatarInitials,
                color: employee.avatarColor,
                size: AppSpacing.avatar2xl,
                status: employee.status,
                showStatusRing: true,
              ),
              const SizedBox(width: AppSpacing.s4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      employee.name,
                      style: AppTypography.headingLg(
                        color: isDark ? AppColors.gray50 : AppColors.gray900,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      employee.role,
                      style: AppTypography.body(
                        color: isDark ? AppColors.gray400 : AppColors.gray600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.group_rounded,
                          size: 13,
                          color: isDark ? AppColors.gray400 : AppColors.gray500,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          employee.team,
                          style: AppTypography.caption(
                            color:
                                isDark ? AppColors.gray400 : AppColors.gray500,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.s3),
                        Icon(
                          Icons.badge_rounded,
                          size: 13,
                          color: isDark ? AppColors.gray400 : AppColors.gray500,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          employee.id,
                          style: AppTypography.mono(
                            color:
                                isDark ? AppColors.gray400 : AppColors.gray500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s4),
          Row(
            children: [
              StatusChip(status: employee.status),
              const SizedBox(width: AppSpacing.s2),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: (isDark ? AppColors.darkElevated : AppColors.gray100),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                  border: Border.all(
                    color: isDark ? AppColors.darkBorder : AppColors.gray200,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.access_time_rounded,
                      size: 11,
                      color: isDark ? AppColors.gray400 : AppColors.gray500,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Last seen: ${employee.lastSeen}',
                      style: AppTypography.caption(
                        color: isDark ? AppColors.gray400 : AppColors.gray500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showPingDialog(BuildContext context, bool isDark) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: isDark ? AppColors.darkSurface : AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        ),
        title: Text(
          'Ping ${employee.name}',
          style: AppTypography.headingLg(
            color: isDark ? AppColors.gray50 : AppColors.gray900,
          ),
        ),
        content: Text(
          'Send a notification to alert this employee to check in or respond.',
          style: AppTypography.body(
            color: isDark ? AppColors.gray400 : AppColors.gray600,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel',
                style: AppTypography.label(color: AppColors.gray500)),
          ),
          ElevatedButton(
            onPressed: () {
              HapticFeedback.mediumImpact();
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Ping sent to ${employee.name}'),
                  backgroundColor: AppColors.primary600,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  ),
                ),
              );
            },
            child: const Text('Send Ping'),
          ),
        ],
      ),
    );
  }
}

// ─── Overview Tab ─────────────────────────────────────────────────────────────

class _OverviewTab extends ConsumerWidget {
  final EmployeeModel employee;
  final AttendanceModel? attendance;
  final bool isDark;

  const _OverviewTab({
    required this.employee,
    required this.attendance,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.s4),
      children: [
        // Attendance Summary
        _SectionHeader(title: 'Attendance Summary', isDark: isDark),
        _AttendanceSummaryCard(
                employee: employee, attendance: attendance, isDark: isDark)
            .animate()
            .fadeIn(duration: 350.ms)
            .slideY(begin: 0.1, end: 0),
        const SizedBox(height: AppSpacing.s4),

        // GPS Health
        _SectionHeader(title: 'GPS Health', isDark: isDark),
        _GpsHealthCard(employee: employee, isDark: isDark)
            .animate(delay: 60.ms)
            .fadeIn(duration: 350.ms)
            .slideY(begin: 0.1, end: 0),
        const SizedBox(height: AppSpacing.s4),

        // Compliance Status
        _SectionHeader(title: 'Compliance Status', isDark: isDark),
        _ComplianceCard(employee: employee, isDark: isDark)
            .animate(delay: 120.ms)
            .fadeIn(duration: 350.ms)
            .slideY(begin: 0.1, end: 0),
        const SizedBox(height: AppSpacing.s4),

        // Assigned Site
        _SectionHeader(title: 'Assigned Site', isDark: isDark),
        _AssignedSiteCard(employee: employee, isDark: isDark)
            .animate(delay: 180.ms)
            .fadeIn(duration: 350.ms)
            .slideY(begin: 0.1, end: 0),
        const SizedBox(height: AppSpacing.s4),

        // Productivity Metrics
        _SectionHeader(title: 'Productivity Metrics', isDark: isDark),
        _ProductivityCard(employee: employee, isDark: isDark)
            .animate(delay: 240.ms)
            .fadeIn(duration: 350.ms)
            .slideY(begin: 0.1, end: 0),
        const SizedBox(height: AppSpacing.s8),
      ],
    );
  }
}

// ─── Activity & Tasks Tab ─────────────────────────────────────────────────────

class _ActivityTab extends ConsumerWidget {
  final EmployeeModel employee;
  final List<TaskModel> tasks;
  final bool isDark;

  const _ActivityTab({
    required this.employee,
    required this.tasks,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.s4),
      children: [
        // Task Progress
        _SectionHeader(title: 'Task Progress', isDark: isDark),
        _TaskProgressCard(
                tasks: tasks, employee: employee, isDark: isDark)
            .animate()
            .fadeIn(duration: 350.ms)
            .slideY(begin: 0.1, end: 0),
        const SizedBox(height: AppSpacing.s4),

        // Task List
        _SectionHeader(title: "Today's Tasks", isDark: isDark),
        ...tasks.asMap().entries.map((entry) {
          return Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.s2),
            child: _TaskItemCard(task: entry.value, isDark: isDark)
                .animate(delay: Duration(milliseconds: entry.key * 60))
                .fadeIn(duration: 300.ms)
                .slideX(begin: 0.05, end: 0),
          );
        }),
        const SizedBox(height: AppSpacing.s4),

        // Route Timeline
        _SectionHeader(title: 'Route Timeline', isDark: isDark),
        _RouteTimelineCard(isDark: isDark)
            .animate(delay: 200.ms)
            .fadeIn(duration: 350.ms)
            .slideY(begin: 0.1, end: 0),
        const SizedBox(height: AppSpacing.s4),

        // Geofence History
        _SectionHeader(title: 'Geofence History', isDark: isDark),
        _GeofenceHistoryCard(isDark: isDark)
            .animate(delay: 260.ms)
            .fadeIn(duration: 350.ms)
            .slideY(begin: 0.1, end: 0),
        const SizedBox(height: AppSpacing.s8),
      ],
    );
  }
}

// ─── Alerts Tab ───────────────────────────────────────────────────────────────

class _AlertsTab extends ConsumerWidget {
  final List<AlertModel> alerts;
  final bool isDark;

  const _AlertsTab({required this.alerts, required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (alerts.isEmpty) {
      return _EmptyAlertsState(isDark: isDark);
    }
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.s4),
      children: [
        _SectionHeader(title: 'Recent Alerts', isDark: isDark),
        ...alerts.asMap().entries.map((entry) {
          return Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.s2),
            child: _AlertItemCard(alert: entry.value, isDark: isDark)
                .animate(delay: Duration(milliseconds: entry.key * 60))
                .fadeIn(duration: 300.ms)
                .slideY(begin: 0.1, end: 0),
          );
        }),
        const SizedBox(height: AppSpacing.s8),
      ],
    );
  }
}

// ─── Section Header ───────────────────────────────────────────────────────────

class _SectionHeader extends ConsumerWidget {
  final String title;
  final bool isDark;
  final Widget? trailing;

  const _SectionHeader({required this.title, required this.isDark}) : trailing = null;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title.toUpperCase(),
            style: AppTypography.labelCaps(
              color: isDark ? AppColors.gray400 : AppColors.gray500,
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

// ─── Attendance Summary Card ──────────────────────────────────────────────────

class _AttendanceSummaryCard extends ConsumerWidget {
  final EmployeeModel employee;
  final AttendanceModel? attendance;
  final bool isDark;

  const _AttendanceSummaryCard(
      {required this.employee, required this.attendance, required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final attendanceColor = employee.attendancePercent >= 90
        ? AppColors.success500
        : employee.attendancePercent >= 75
            ? AppColors.amber500
            : AppColors.danger500;

    return _SurfaceCard(
      isDark: isDark,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _StatCell(
                  label: 'Check-In',
                  value: employee.checkInTime,
                  icon: Icons.login_rounded,
                  iconColor: AppColors.success500,
                  isDark: isDark,
                ),
              ),
              _VerticalDivider(isDark: isDark),
              Expanded(
                child: _StatCell(
                  label: 'Check-Out',
                  value: employee.checkOutTime ?? 'Active',
                  icon: Icons.logout_rounded,
                  iconColor: employee.checkOutTime != null
                      ? AppColors.gray500
                      : AppColors.primary600,
                  isDark: isDark,
                ),
              ),
              _VerticalDivider(isDark: isDark),
              Expanded(
                child: _StatCell(
                  label: 'Hours Today',
                  value: '${employee.hoursToday}h',
                  icon: Icons.access_time_rounded,
                  iconColor: AppColors.primary600,
                  isDark: isDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s4),
          Divider(
              color: isDark ? AppColors.darkBorder : AppColors.gray200,
              height: 1),
          const SizedBox(height: AppSpacing.s4),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Monthly Attendance',
                      style: AppTypography.bodySm(
                          color: isDark ? AppColors.gray400 : AppColors.gray500),
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                      child: LinearProgressIndicator(
                        value: employee.attendancePercent / 100,
                        minHeight: 8,
                        backgroundColor:
                            isDark ? AppColors.darkElevated : AppColors.gray100,
                        valueColor:
                            AlwaysStoppedAnimation<Color>(attendanceColor),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.s4),
              Text(
                '${employee.attendancePercent.toInt()}%',
                style: AppTypography.headingLg(color: attendanceColor),
              ),
            ],
          ),
          if (attendance != null) ...[
            const SizedBox(height: AppSpacing.s3),
            Row(
              children: [
                AttendanceStatusChip(status: attendance!.status, size: ChipSize.sm),
                const SizedBox(width: AppSpacing.s2),
                Text(
                  attendance!.duration.isNotEmpty && attendance!.duration != '—'
                      ? 'Duration: ${attendance!.duration}'
                      : 'No record',
                  style: AppTypography.bodySm(
                      color: isDark ? AppColors.gray400 : AppColors.gray500),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

// ─── GPS Health Card ─────────────────────────────────────────────────────────

class _GpsHealthCard extends ConsumerWidget {
  final EmployeeModel employee;
  final bool isDark;

  const _GpsHealthCard({required this.employee, required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final batteryColor = employee.batteryPercent > 50
        ? AppColors.success500
        : employee.batteryPercent > 20
            ? AppColors.amber500
            : AppColors.dangerRose;

    return _SurfaceCard(
      isDark: isDark,
      child: Column(
        children: [
          // GPS Toggle row
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: (employee.gpsEnabled
                          ? AppColors.success500
                          : AppColors.danger500)
                      .withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                ),
                child: Icon(
                  employee.gpsEnabled
                      ? Icons.gps_fixed_rounded
                      : Icons.gps_off_rounded,
                  size: 20,
                  color: employee.gpsEnabled
                      ? AppColors.success500
                      : AppColors.danger500,
                ),
              ),
              const SizedBox(width: AppSpacing.s3),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'GPS Signal',
                      style: AppTypography.bodyMedium(
                          color: isDark ? AppColors.gray100 : AppColors.gray900),
                    ),
                    Text(
                      employee.gpsEnabled ? 'Active & Transmitting' : 'GPS Disabled',
                      style: AppTypography.bodySm(
                          color: employee.gpsEnabled
                              ? AppColors.success500
                              : AppColors.danger500),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: employee.gpsEnabled
                      ? AppColors.success500.withValues(alpha: 0.12)
                      : AppColors.danger500.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
                child: Text(
                  employee.gpsEnabled ? 'ON' : 'OFF',
                  style: AppTypography.label(
                      color: employee.gpsEnabled
                          ? AppColors.success500
                          : AppColors.danger500),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s4),
          Divider(
              color: isDark ? AppColors.darkBorder : AppColors.gray200, height: 1),
          const SizedBox(height: AppSpacing.s4),
          // Battery row
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: batteryColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                ),
                child: Icon(
                  employee.batteryPercent > 50
                      ? Icons.battery_full_rounded
                      : employee.batteryPercent > 20
                          ? Icons.battery_3_bar_rounded
                          : Icons.battery_alert_rounded,
                  size: 20,
                  color: batteryColor,
                ),
              ),
              const SizedBox(width: AppSpacing.s3),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Battery Level',
                      style: AppTypography.bodyMedium(
                          color: isDark ? AppColors.gray100 : AppColors.gray900),
                    ),
                    const SizedBox(height: 4),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                      child: LinearProgressIndicator(
                        value: employee.batteryPercent / 100,
                        minHeight: 6,
                        backgroundColor:
                            isDark ? AppColors.darkElevated : AppColors.gray100,
                        valueColor: AlwaysStoppedAnimation<Color>(batteryColor),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.s3),
              Text(
                '${employee.batteryPercent}%',
                style: AppTypography.heading(color: batteryColor),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s4),
          Divider(
              color: isDark ? AppColors.darkBorder : AppColors.gray200, height: 1),
          const SizedBox(height: AppSpacing.s4),
          // Location row
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.info500.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                ),
                child: const Icon(Icons.location_on_rounded,
                    size: 20, color: AppColors.info500),
              ),
              const SizedBox(width: AppSpacing.s3),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Current Location',
                      style: AppTypography.bodyMedium(
                          color: isDark ? AppColors.gray100 : AppColors.gray900),
                    ),
                    Text(
                      employee.currentLocation ?? 'Unknown',
                      style: AppTypography.bodySm(
                          color: isDark ? AppColors.gray400 : AppColors.gray500),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded,
                  size: 18,
                  color: isDark ? AppColors.gray600 : AppColors.gray300),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Compliance Card ─────────────────────────────────────────────────────────

class _ComplianceCard extends ConsumerWidget {
  final EmployeeModel employee;
  final bool isDark;

  const _ComplianceCard({required this.employee, required this.isDark});

  bool get _isBreach =>
      employee.status == EmployeeStatus.breach ||
      employee.status == EmployeeStatus.outsideZone;

  bool get _isCompliant =>
      employee.status == EmployeeStatus.insideZone ||
      employee.status == EmployeeStatus.active;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final complianceColor =
        _isBreach ? AppColors.dangerRose : AppColors.success500;
    final complianceLabel = _isBreach
        ? 'BREACH DETECTED'
        : _isCompliant
            ? 'COMPLIANT'
            : 'MONITORING';
    final complianceDesc = _isBreach
        ? 'Employee is outside assigned geofence zone. Immediate attention required.'
        : _isCompliant
            ? 'Employee is within assigned geofence zone.'
            : 'Compliance status is being monitored.';

    return _SurfaceCard(
      isDark: isDark,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: complianceColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                ),
                child: Icon(
                  _isBreach
                      ? Icons.shield_rounded
                      : Icons.verified_user_rounded,
                  size: 22,
                  color: complianceColor,
                ),
              ),
              const SizedBox(width: AppSpacing.s3),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      complianceLabel,
                      style: AppTypography.label(color: complianceColor),
                    ),
                    Text(
                      complianceDesc,
                      style: AppTypography.bodySm(
                          color: isDark ? AppColors.gray400 : AppColors.gray600),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s4),
          Divider(
              color: isDark ? AppColors.darkBorder : AppColors.gray200, height: 1),
          const SizedBox(height: AppSpacing.s4),
          Row(
            children: [
              _ComplianceStat(
                  label: 'Today Breaches',
                  value: _isBreach ? '1' : '0',
                  color: _isBreach ? AppColors.dangerRose : AppColors.success500,
                  isDark: isDark),
              _VerticalDivider(isDark: isDark),
              _ComplianceStat(
                  label: 'This Week',
                  value: '2',
                  color: AppColors.amber500,
                  isDark: isDark),
              _VerticalDivider(isDark: isDark),
              _ComplianceStat(
                  label: 'This Month',
                  value: '5',
                  color: isDark ? AppColors.gray300 : AppColors.gray700,
                  isDark: isDark),
            ],
          ),
        ],
      ),
    );
  }
}

class _ComplianceStat extends ConsumerWidget {
  final String label;
  final String value;
  final Color color;
  final bool isDark;

  const _ComplianceStat(
      {required this.label,
      required this.value,
      required this.color,
      required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Expanded(
      child: Column(
        children: [
          Text(value, style: AppTypography.headingLg(color: color)),
          Text(label,
              style: AppTypography.caption(
                  color: isDark ? AppColors.gray500 : AppColors.gray400),
              textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

// ─── Assigned Site Card ──────────────────────────────────────────────────────

class _AssignedSiteCard extends ConsumerWidget {
  final EmployeeModel employee;
  final bool isDark;

  const _AssignedSiteCard({required this.employee, required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Match to a site in MockData
    final site = <dynamic>[].firstWhere(
      (s) => s.name == employee.assignedSite,
      orElse: () => <dynamic>[].first,
    );

    return _SurfaceCard(
      isDark: isDark,
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.primary600.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                ),
                child: const Icon(Icons.business_rounded,
                    size: 20, color: AppColors.primary600),
              ),
              const SizedBox(width: AppSpacing.s3),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      employee.assignedSite ?? 'No site assigned',
                      style: AppTypography.bodyMedium(
                          color: isDark ? AppColors.gray100 : AppColors.gray900),
                    ),
                    Text(
                      site.address,
                      style: AppTypography.bodySm(
                          color: isDark ? AppColors.gray400 : AppColors.gray500),
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: site.isActive
                      ? AppColors.success500.withValues(alpha: 0.12)
                      : AppColors.gray200,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
                child: Text(
                  site.isActive ? 'Active' : 'Inactive',
                  style: AppTypography.caption(
                      color: site.isActive
                          ? AppColors.success600
                          : AppColors.gray500),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s4),
          Divider(
              color: isDark ? AppColors.darkBorder : AppColors.gray200, height: 1),
          const SizedBox(height: AppSpacing.s4),
          Row(
            children: [
              Expanded(
                child: _StatCell(
                  label: 'On Site',
                  value: '${site.currentEmployees}/${site.totalAssigned}',
                  icon: Icons.people_rounded,
                  iconColor: AppColors.primary600,
                  isDark: isDark,
                ),
              ),
              _VerticalDivider(isDark: isDark),
              Expanded(
                child: _StatCell(
                  label: 'Open Tasks',
                  value: '${site.openTasks}',
                  icon: Icons.task_alt_rounded,
                  iconColor: AppColors.amber500,
                  isDark: isDark,
                ),
              ),
              _VerticalDivider(isDark: isDark),
              Expanded(
                child: _StatCell(
                  label: 'Last Visit',
                  value: site.lastVisit,
                  icon: Icons.access_time_rounded,
                  iconColor: AppColors.gray500,
                  isDark: isDark,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Productivity Metrics Card ────────────────────────────────────────────────

class _ProductivityCard extends ConsumerWidget {
  final EmployeeModel employee;
  final bool isDark;

  const _ProductivityCard({required this.employee, required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return _SurfaceCard(
      isDark: isDark,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _MetricTile(
                  label: 'Tasks Done',
                  value: '${employee.tasksCompleted}',
                  icon: Icons.task_alt_rounded,
                  color: AppColors.success500,
                  isDark: isDark,
                ),
              ),
              Expanded(
                child: _MetricTile(
                  label: 'Hours Active',
                  value: '${employee.hoursToday}h',
                  icon: Icons.timer_rounded,
                  color: AppColors.primary600,
                  isDark: isDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s3),
          Row(
            children: [
              Expanded(
                child: _MetricTile(
                  label: 'Distance',
                  value: '8.4 km',
                  icon: Icons.route_rounded,
                  color: AppColors.teal500,
                  isDark: isDark,
                ),
              ),
              Expanded(
                child: _MetricTile(
                  label: 'Sites Visited',
                  value: '2',
                  icon: Icons.pin_drop_rounded,
                  color: AppColors.amber500,
                  isDark: isDark,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetricTile extends ConsumerWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final bool isDark;

  const _MetricTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      margin: const EdgeInsets.all(4),
      padding: const EdgeInsets.all(AppSpacing.s3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: color.withValues(alpha: 0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(height: AppSpacing.s2),
          Text(value, style: AppTypography.headingLg(color: color)),
          Text(
            label,
            style: AppTypography.caption(
                color: isDark ? AppColors.gray400 : AppColors.gray500),
          ),
        ],
      ),
    );
  }
}

// ─── Task Progress Card ───────────────────────────────────────────────────────

class _TaskProgressCard extends ConsumerWidget {
  final List<TaskModel> tasks;
  final EmployeeModel employee;
  final bool isDark;

  const _TaskProgressCard(
      {required this.tasks, required this.employee, required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final completed = tasks.where((t) => t.status == TaskStatus.completed).length;
    final total = tasks.length;
    final percent = total == 0 ? 0.0 : completed / total;

    return _SurfaceCard(
      isDark: isDark,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$completed / $total Tasks Completed',
                    style: AppTypography.heading(
                        color: isDark ? AppColors.gray100 : AppColors.gray900),
                  ),
                  Text(
                    '${(percent * 100).toInt()}% completion rate today',
                    style: AppTypography.bodySm(
                        color: isDark ? AppColors.gray400 : AppColors.gray500),
                  ),
                ],
              ),
              SizedBox(
                width: 48,
                height: 48,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CircularProgressIndicator(
                      value: percent,
                      strokeWidth: 5,
                      backgroundColor:
                          isDark ? AppColors.darkElevated : AppColors.gray100,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                          AppColors.primary600),
                    ),
                    Center(
                      child: Text(
                        '${(percent * 100).toInt()}%',
                        style: AppTypography.caption(color: AppColors.primary600)
                            .copyWith(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s3),
          Row(
            children: [
              _TaskBadge(
                  label: 'Completed', count: completed, color: AppColors.success500),
              const SizedBox(width: AppSpacing.s2),
              _TaskBadge(
                  label: 'In Progress',
                  count: tasks
                      .where((t) => t.status == TaskStatus.inProgress)
                      .length,
                  color: AppColors.primary600),
              const SizedBox(width: AppSpacing.s2),
              _TaskBadge(
                  label: 'Overdue',
                  count:
                      tasks.where((t) => t.status == TaskStatus.overdue).length,
                  color: AppColors.dangerRose),
            ],
          ),
        ],
      ),
    );
  }
}

class _TaskBadge extends ConsumerWidget {
  final String label;
  final int count;
  final Color color;

  const _TaskBadge(
      {required this.label, required this.count, required this.color});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
        border: Border.all(color: color.withValues(alpha: 0.20)),
      ),
      child: Row(
        children: [
          Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
          const SizedBox(width: 5),
          Text(
            '$count $label',
            style: AppTypography.caption(color: color),
          ),
        ],
      ),
    );
  }
}

// ─── Task Item Card ───────────────────────────────────────────────────────────

class _TaskItemCard extends ConsumerWidget {
  final TaskModel task;
  final bool isDark;

  const _TaskItemCard({required this.task, required this.isDark});

  Color get _priorityColor {
    switch (task.priority) {
      case TaskPriority.high:
        return AppColors.dangerRose;
      case TaskPriority.medium:
        return AppColors.amber500;
      case TaskPriority.low:
        return AppColors.success500;
    }
  }

  Color get _statusColor {
    switch (task.status) {
      case TaskStatus.completed:
        return AppColors.success500;
      case TaskStatus.inProgress:
        return AppColors.primary600;
      case TaskStatus.overdue:
        return AppColors.dangerRose;
      case TaskStatus.pending:
        return AppColors.gray500;
    }
  }

  String get _statusLabel {
    switch (task.status) {
      case TaskStatus.completed:
        return 'Done';
      case TaskStatus.inProgress:
        return 'In Progress';
      case TaskStatus.overdue:
        return 'Overdue';
      case TaskStatus.pending:
        return 'Pending';
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s3),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.white,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(
          color: task.status == TaskStatus.overdue
              ? AppColors.dangerRose.withValues(alpha: 0.4)
              : (isDark ? AppColors.darkBorder : AppColors.gray200),
        ),
        boxShadow: AppTheme.shadowLow,
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 44,
            decoration: BoxDecoration(
              color: _priorityColor,
              borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
            ),
          ),
          const SizedBox(width: AppSpacing.s3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: AppTypography.bodyMedium(
                      color: isDark ? AppColors.gray100 : AppColors.gray900),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Icon(Icons.pin_drop_outlined,
                        size: 12,
                        color: isDark ? AppColors.gray500 : AppColors.gray400),
                    const SizedBox(width: 3),
                    Text(task.site,
                        style: AppTypography.caption(
                            color: isDark
                                ? AppColors.gray500
                                : AppColors.gray400)),
                    Text(' · ',
                        style: AppTypography.caption(
                            color: isDark
                                ? AppColors.gray600
                                : AppColors.gray300)),
                    Icon(Icons.schedule_rounded,
                        size: 12,
                        color: isDark ? AppColors.gray500 : AppColors.gray400),
                    const SizedBox(width: 3),
                    Text(task.dueTime,
                        style: AppTypography.caption(
                            color: isDark
                                ? AppColors.gray500
                                : AppColors.gray400)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.s2),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: _statusColor.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
            ),
            child: Text(_statusLabel,
                style: AppTypography.caption(color: _statusColor)),
          ),
        ],
      ),
    );
  }
}

// ─── Route Timeline Card ─────────────────────────────────────────────────────

class _RouteTimelineCard extends ConsumerWidget {
  final bool isDark;

  const _RouteTimelineCard({required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final events = <dynamic>[];

    return _SurfaceCard(
      isDark: isDark,
      child: Column(
        children: events.asMap().entries.map((entry) {
          final i = entry.key;
          final event = entry.value;
          final isLast = i == events.length - 1;

          return _RouteEventRow(
            event: event,
            isLast: isLast,
            isDark: isDark,
          );
        }).toList(),
      ),
    );
  }
}

class _RouteEventRow extends ConsumerWidget {
  final RouteEventModel event;
  final bool isLast;
  final bool isDark;

  const _RouteEventRow(
      {required this.event, required this.isLast, required this.isDark});

  Color get _dotColor {
    switch (event.type) {
      case RouteEventType.checkIn:
        return AppColors.success500;
      case RouteEventType.checkOut:
        return AppColors.gray500;
      case RouteEventType.siteArrival:
        return AppColors.primary600;
      case RouteEventType.siteDeparture:
        return AppColors.info500;
      case RouteEventType.breakStart:
      case RouteEventType.breakEnd:
        return AppColors.amber500;
      case RouteEventType.breach:
        return AppColors.dangerRose;
    }
  }

  IconData get _icon {
    switch (event.type) {
      case RouteEventType.checkIn:
        return Icons.login_rounded;
      case RouteEventType.checkOut:
        return Icons.logout_rounded;
      case RouteEventType.siteArrival:
        return Icons.location_on_rounded;
      case RouteEventType.siteDeparture:
        return Icons.directions_walk_rounded;
      case RouteEventType.breakStart:
        return Icons.coffee_rounded;
      case RouteEventType.breakEnd:
        return Icons.play_arrow_rounded;
      case RouteEventType.breach:
        return Icons.shield_rounded;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline line + dot
          Column(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: _dotColor.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                  border: Border.all(color: _dotColor, width: 1.5),
                ),
                child: Icon(_icon, size: 12, color: _dotColor),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 1.5,
                    color: isDark ? AppColors.darkBorder : AppColors.gray200,
                    margin: const EdgeInsets.symmetric(vertical: 2),
                  ),
                ),
            ],
          ),
          const SizedBox(width: AppSpacing.s3),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : AppSpacing.s4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          event.event,
                          style: AppTypography.bodyMedium(
                              color: isDark
                                  ? AppColors.gray100
                                  : AppColors.gray900),
                        ),
                      ),
                      Text(
                        event.time,
                        style: AppTypography.caption(
                            color: isDark
                                ? AppColors.gray500
                                : AppColors.gray400),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Icon(Icons.location_on_outlined,
                          size: 11,
                          color: isDark ? AppColors.gray500 : AppColors.gray400),
                      const SizedBox(width: 3),
                      Expanded(
                        child: Text(
                          event.location,
                          style: AppTypography.caption(
                              color: isDark
                                  ? AppColors.gray500
                                  : AppColors.gray400),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Geofence History Card ────────────────────────────────────────────────────

class _GeofenceHistoryCard extends ConsumerWidget {
  final bool isDark;

  const _GeofenceHistoryCard({required this.isDark});

  static const _geofenceEvents = [
    _GeofenceEvent(
        time: '09:45 AM',
        zone: 'Site A — Commercial Zone',
        type: 'Entry',
        isEntry: true),
    _GeofenceEvent(
        time: '11:30 AM',
        zone: 'Site A — Commercial Zone',
        type: 'Exit',
        isEntry: false),
    _GeofenceEvent(
        time: '12:45 PM',
        zone: 'Site B — Restricted Zone 3',
        type: 'Entry',
        isEntry: true),
    _GeofenceEvent(
        time: '14:30 PM',
        zone: 'Site B — Restricted Zone 3',
        type: 'BREACH',
        isEntry: false,
        isBreach: true),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return _SurfaceCard(
      isDark: isDark,
      child: Column(
        children: _geofenceEvents.asMap().entries.map((entry) {
          final event = entry.value;
          final isLast = entry.key == _geofenceEvents.length - 1;
          final color = event.isBreach
              ? AppColors.dangerRose
              : event.isEntry
                  ? AppColors.success500
                  : AppColors.gray500;

          return Padding(
            padding: EdgeInsets.only(bottom: isLast ? 0 : AppSpacing.s3),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                  ),
                  child: Icon(
                    event.isBreach
                        ? Icons.warning_rounded
                        : event.isEntry
                            ? Icons.login_rounded
                            : Icons.logout_rounded,
                    size: 15,
                    color: color,
                  ),
                ),
                const SizedBox(width: AppSpacing.s3),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        event.zone,
                        style: AppTypography.bodySm(
                            color: isDark ? AppColors.gray200 : AppColors.gray800),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        event.time,
                        style: AppTypography.caption(
                            color: isDark
                                ? AppColors.gray500
                                : AppColors.gray400),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                  ),
                  child: Text(event.type,
                      style: AppTypography.caption(color: color)),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _GeofenceEvent {
  final String time;
  final String zone;
  final String type;
  final bool isEntry;
  final bool isBreach;

  const _GeofenceEvent({
    required this.time,
    required this.zone,
    required this.type,
    required this.isEntry,
    this.isBreach = false,
  });
}

// ─── Alert Item Card ─────────────────────────────────────────────────────────

class _AlertItemCard extends ConsumerWidget {
  final AlertModel alert;
  final bool isDark;

  const _AlertItemCard({required this.alert, required this.isDark});

  Color get _alertColor {
    switch (alert.type) {
      case AlertType.geofenceBreach:
        return AppColors.dangerRose;
      case AlertType.noCheckIn:
        return AppColors.danger500;
      case AlertType.lowBattery:
        return AppColors.amber500;
      case AlertType.gpsOff:
        return AppColors.violet500;
      case AlertType.checkIn:
        return AppColors.success500;
      case AlertType.taskComplete:
        return AppColors.success500;
      default:
        return AppColors.primary600;
    }
  }

  IconData get _alertIcon {
    switch (alert.type) {
      case AlertType.geofenceBreach:
        return Icons.shield_rounded;
      case AlertType.noCheckIn:
        return Icons.person_off_rounded;
      case AlertType.lowBattery:
        return Icons.battery_alert_rounded;
      case AlertType.gpsOff:
        return Icons.gps_off_rounded;
      case AlertType.checkIn:
        return Icons.check_circle_rounded;
      case AlertType.taskComplete:
        return Icons.task_alt_rounded;
      default:
        return Icons.notifications_rounded;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final color = _alertColor;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.s3),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.white,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(
          color: alert.isRead
              ? (isDark ? AppColors.darkBorder : AppColors.gray200)
              : color.withValues(alpha: 0.35),
        ),
        boxShadow: AppTheme.shadowLow,
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
            ),
            child: Icon(_alertIcon, size: 16, color: color),
          ),
          const SizedBox(width: AppSpacing.s3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  alert.title,
                  style: AppTypography.bodyMedium(
                      color: isDark ? AppColors.gray100 : AppColors.gray900),
                ),
                Text(
                  alert.body,
                  style: AppTypography.bodySm(
                      color: isDark ? AppColors.gray400 : AppColors.gray600),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.s2),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                alert.timestamp,
                style: AppTypography.caption(
                    color: isDark ? AppColors.gray500 : AppColors.gray400),
              ),
              if (!alert.isRead) ...[
                const SizedBox(height: 4),
                Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Empty Alerts State ───────────────────────────────────────────────────────

class _EmptyAlertsState extends ConsumerWidget {
  final bool isDark;

  const _EmptyAlertsState({required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.s5),
            decoration: BoxDecoration(
              color: AppColors.success500.withValues(alpha: 0.10),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.verified_rounded,
                size: 40, color: AppColors.success500),
          ),
          const SizedBox(height: AppSpacing.s4),
          Text(
            'No Alerts',
            style: AppTypography.headingLg(
                color: isDark ? AppColors.gray100 : AppColors.gray800),
          ),
          const SizedBox(height: AppSpacing.s2),
          Text(
            'This employee has no recent alerts.',
            style: AppTypography.body(
                color: isDark ? AppColors.gray400 : AppColors.gray500),
          ),
        ],
      ),
    );
  }
}

// ─── Shared UI Primitives ─────────────────────────────────────────────────────

class _SurfaceCard extends ConsumerWidget {
  final Widget child;
  final bool isDark;
  final EdgeInsetsGeometry? padding;

  const _SurfaceCard({required this.child, required this.isDark}) : padding = null;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      width: double.infinity,
      padding: padding ?? const EdgeInsets.all(AppSpacing.s4),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.white,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border:
            Border.all(color: isDark ? AppColors.darkBorder : AppColors.gray200),
        boxShadow: AppTheme.shadowLow,
      ),
      child: child,
    );
  }
}

class _StatCell extends ConsumerWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color iconColor;
  final bool isDark;

  const _StatCell({
    required this.label,
    required this.value,
    required this.icon,
    required this.iconColor,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        Icon(icon, size: 16, color: iconColor),
        const SizedBox(height: 4),
        Text(
          value,
          style: AppTypography.heading(
              color: isDark ? AppColors.gray100 : AppColors.gray900),
        ),
        Text(
          label,
          style: AppTypography.caption(
              color: isDark ? AppColors.gray500 : AppColors.gray400),
        ),
      ],
    );
  }
}

class _VerticalDivider extends ConsumerWidget {
  final bool isDark;

  const _VerticalDivider({required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      width: 1,
      height: 48,
      color: isDark ? AppColors.darkBorder : AppColors.gray200,
    );
  }
}
