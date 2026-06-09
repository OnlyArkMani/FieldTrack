import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/models/employee_model.dart';
import '../../supervisor/presentation/providers/supervisor_provider.dart';
import '../../../shared/widgets/app_avatar.dart';
import '../../../shared/widgets/metric_card.dart';
import '../widgets/check_in_hero_card.dart';
import '../providers/attendance_provider.dart';
import 'package:geolocator/geolocator.dart';

class EmployeeHomeScreen extends ConsumerStatefulWidget {
  const EmployeeHomeScreen({super.key});

  @override
  ConsumerState<EmployeeHomeScreen> createState() => _EmployeeHomeScreenState();
}

class _EmployeeHomeScreenState extends ConsumerState<EmployeeHomeScreen> {
  bool _isLoadingCheckIn = false;

  Future<Position?> _getLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Location services are disabled.')));
      return null;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Location permissions are denied.')));
        return null;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Location permissions are permanently denied, we cannot request permissions.')));
      return null;
    } 

    return await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
  }


  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.darkBg : AppColors.gray50;
    
    final attendanceState = ref.watch(attendanceProvider);

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.primary600,
          onRefresh: () async => ref.read(attendanceProvider.notifier).fetchTodayShift(),
          child: CustomScrollView(
            slivers: [
              // ── Top Bar ──────────────────────────────────────────
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.s4, AppSpacing.s4, AppSpacing.s4, 0,
                  ),
                  child: Row(
                    children: [
                      AppAvatar(
                        initials: (ref.watch(employeeDetailsProvider('current')).valueOrNull ?? const EmployeeModel(id: '', name: '', role: '', team: '', avatarInitials: '', avatarColor: Color(0x00000000), status: EmployeeStatus.offline, lastSeen: '', attendancePercent: 0, hoursToday: 0, tasksCompleted: 0, checkInTime: '', isCheckedIn: false, batteryPercent: 0, gpsEnabled: false)).avatarInitials,
                        color: (ref.watch(employeeDetailsProvider('current')).valueOrNull ?? const EmployeeModel(id: '', name: '', role: '', team: '', avatarInitials: '', avatarColor: Color(0x00000000), status: EmployeeStatus.offline, lastSeen: '', attendancePercent: 0, hoursToday: 0, tasksCompleted: 0, checkInTime: '', isCheckedIn: false, batteryPercent: 0, gpsEnabled: false)).avatarColor,
                        size: AppSpacing.avatarMd,
                        status: (ref.watch(employeeDetailsProvider('current')).valueOrNull ?? const EmployeeModel(id: '', name: '', role: '', team: '', avatarInitials: '', avatarColor: Color(0x00000000), status: EmployeeStatus.offline, lastSeen: '', attendancePercent: 0, hoursToday: 0, tasksCompleted: 0, checkInTime: '', isCheckedIn: false, batteryPercent: 0, gpsEnabled: false)).status,
                        showStatusRing: true,
                      ),
                      const SizedBox(width: AppSpacing.s3),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Good morning 👋',
                              style: AppTypography.caption(
                                color: isDark ? AppColors.gray400 : AppColors.gray500,
                              ),
                            ),
                            Text(
                              (ref.watch(employeeDetailsProvider('current')).valueOrNull ?? const EmployeeModel(id: '', name: '', role: '', team: '', avatarInitials: '', avatarColor: Color(0x00000000), status: EmployeeStatus.offline, lastSeen: '', attendancePercent: 0, hoursToday: 0, tasksCompleted: 0, checkInTime: '', isCheckedIn: false, batteryPercent: 0, gpsEnabled: false)).name,
                              style: AppTypography.heading(
                                color: isDark ? AppColors.gray50 : AppColors.gray900,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Icon(
                              Icons.notifications_outlined,
                              color: isDark ? AppColors.gray300 : AppColors.gray700,
                            ),
                            Positioned(
                              right: -2,
                              top: -2,
                              child: Container(
                                width: 8,
                                height: 8,
                                decoration: const BoxDecoration(
                                  color: AppColors.dangerRose,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ).animate().fadeIn(duration: 400.ms),
              ),

              SliverToBoxAdapter(child: SizedBox(height: AppSpacing.s5)),

              // ── Check-In Hero Card ────────────────────────────────
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4),
                  child: attendanceState.when(
                    data: (shift) {
                      final isCheckedIn = shift != null && shift.checkOutTime == null;
                      final checkInTime = shift?.checkInTime ?? '';
                      return CheckInHeroCard(
                        isCheckedIn: isCheckedIn,
                        checkInTime: checkInTime,
                        assignedSite: shift?.siteId ?? 'No site assigned',
                        onCheckIn: () async {
                          setState(() => _isLoadingCheckIn = true);
                          try {
                            final pos = await _getLocation();
                            await ref.read(attendanceProvider.notifier).checkIn(lat: pos?.latitude ?? 0.0, lng: pos?.longitude ?? 0.0);
                          } catch(e) {
                            await ref.read(attendanceProvider.notifier).checkIn(lat: 0.0, lng: 0.0);
                          }
                          setState(() => _isLoadingCheckIn = false);
                        },
                        onCheckOut: () async {
                          setState(() => _isLoadingCheckIn = true);
                          try {
                            final pos = await _getLocation();
                            await ref.read(attendanceProvider.notifier).checkOut(lat: pos?.latitude ?? 0.0, lng: pos?.longitude ?? 0.0);
                          } catch(e) {
                            await ref.read(attendanceProvider.notifier).checkOut(lat: 0.0, lng: 0.0);
                          }
                          setState(() => _isLoadingCheckIn = false);
                        },
                      );
                    },
                    loading: () => const Center(child: CircularProgressIndicator()),
                    error: (e, st) => Center(child: Text('Error loading shift: $e')),
                  ),
                ).animate(delay: 100.ms).fadeIn(duration: 400.ms).slideY(begin: 0.2, end: 0),
              ),

              SliverToBoxAdapter(child: SizedBox(height: AppSpacing.s5)),

              // ── Today's Summary ───────────────────────────────────
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Today's Summary",
                        style: AppTypography.heading(
                          color: isDark ? AppColors.gray50 : AppColors.gray900,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.s3),
                      Row(
                        children: [
                          Expanded(
                            child: MetricCard(
                              label: 'Hours',
                              value: '${(ref.watch(employeeDetailsProvider('current')).valueOrNull ?? const EmployeeModel(id: '', name: '', role: '', team: '', avatarInitials: '', avatarColor: Color(0x00000000), status: EmployeeStatus.offline, lastSeen: '', attendancePercent: 0, hoursToday: 0, tasksCompleted: 0, checkInTime: '', isCheckedIn: false, batteryPercent: 0, gpsEnabled: false)).hoursToday}h',
                              accentColor: AppColors.primary600,
                              icon: Icons.access_time_rounded,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.s3),
                          Expanded(
                            child: MetricCard(
                              label: 'Tasks',
                              value: '${(ref.watch(employeeDetailsProvider('current')).valueOrNull ?? const EmployeeModel(id: '', name: '', role: '', team: '', avatarInitials: '', avatarColor: Color(0x00000000), status: EmployeeStatus.offline, lastSeen: '', attendancePercent: 0, hoursToday: 0, tasksCompleted: 0, checkInTime: '', isCheckedIn: false, batteryPercent: 0, gpsEnabled: false)).tasksCompleted}',
                              accentColor: AppColors.success500,
                              icon: Icons.task_alt_rounded,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.s3),
                      Row(
                        children: [
                          Expanded(
                            child: MetricCard(
                              label: 'Attendance',
                              value: '${(ref.watch(employeeDetailsProvider('current')).valueOrNull ?? const EmployeeModel(id: '', name: '', role: '', team: '', avatarInitials: '', avatarColor: Color(0x00000000), status: EmployeeStatus.offline, lastSeen: '', attendancePercent: 0, hoursToday: 0, tasksCompleted: 0, checkInTime: '', isCheckedIn: false, batteryPercent: 0, gpsEnabled: false)).attendancePercent.toInt()}%',
                              accentColor: AppColors.teal500,
                              icon: Icons.calendar_today_rounded,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.s3),
                          Expanded(
                            child: MetricCard(
                              label: 'Distance',
                              value: '8.4 km',
                              accentColor: AppColors.amber500,
                              icon: Icons.route_rounded,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ).animate(delay: 200.ms).fadeIn(duration: 400.ms),
              ),

              SliverToBoxAdapter(child: SizedBox(height: AppSpacing.s5)),

              // ── Activity Feed ─────────────────────────────────────
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Activity',
                        style: AppTypography.heading(
                          color: isDark ? AppColors.gray50 : AppColors.gray900,
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'View All',
                          style: AppTypography.bodySm(color: AppColors.primary600),
                        ),
                      ),
                    ],
                  ),
                ).animate(delay: 300.ms).fadeIn(),
              ),

              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final event = <dynamic>[][index];
                    return Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.s4, 0, AppSpacing.s4, AppSpacing.s2,
                      ),
                      child: _ActivityRow(event: event, isDark: isDark),
                    ).animate(delay: Duration(milliseconds: 350 + index * 50))
                        .fadeIn(duration: 300.ms)
                        .slideX(begin: -0.1, end: 0);
                  },
                  childCount: <dynamic>[].length,
                ),
              ),

              const SliverToBoxAdapter(
                child: SizedBox(height: AppSpacing.s8),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActivityRow extends ConsumerWidget {
  final Map<String, dynamic> event;
  final bool isDark;

  const _ActivityRow({required this.event, required this.isDark});

  IconData get _icon {
    switch (event['type']) {
      case 'checkin':
        return Icons.login_rounded;
      case 'breach':
        return Icons.shield_rounded;
      case 'task':
        return Icons.task_alt_rounded;
      case 'geofence':
        return Icons.location_on_rounded;
      case 'break':
        return Icons.coffee_rounded;
      default:
        return Icons.circle_rounded;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s3),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.white,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.white.withValues(alpha: 0.5),
          width: 1.5,
        ),
        boxShadow: AppTheme.shadowLow,
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: (event['color'] as Color).withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(_icon, size: 16, color: event['color'] as Color),
          ),
          const SizedBox(width: AppSpacing.s3),
          Expanded(
            child: Text(
              event['text'] as String,
              style: AppTypography.bodySm(
                color: isDark ? AppColors.gray300 : AppColors.gray700,
              ),
            ),
          ),
          Text(
            event['time'] as String,
            style: AppTypography.caption(
              color: isDark ? AppColors.gray500 : AppColors.gray400,
            ),
          ),
        ],
      ),
    );
  }
}
