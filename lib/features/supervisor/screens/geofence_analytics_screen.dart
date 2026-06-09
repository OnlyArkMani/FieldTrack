import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/models/employee_model.dart';
import '../presentation/providers/supervisor_provider.dart';

import '../../../shared/widgets/app_avatar.dart';
import '../../../shared/widgets/metric_card.dart';

class GeofenceAnalyticsScreen extends ConsumerWidget {
  final GeofenceModel geofence;

  const GeofenceAnalyticsScreen({
    super.key,
    required this.geofence,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = geofence.color;

    // Filter violations specific to this geofence
    final geofenceViolations = <dynamic>[]
        .where((v) => v.geofenceId == geofence.id)
        .toList();

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.gray50,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // ─── Custom App Bar ──────────────────────────────────────────────
            SliverAppBar(
              floating: true,
              backgroundColor: isDark ? AppColors.darkBg : AppColors.gray50,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
                onPressed: () => context.pop(),
              ),
              title: Text(
                'Geofence Analytics',
                style: AppTypography.heading(
                  color: isDark ? AppColors.gray50 : AppColors.gray900,
                ),
              ),
              centerTitle: true,
            ),

            // ─── Header Info Card ────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4),
                child: Container(
                  padding: AppSpacing.cardPadding,
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkSurface : AppColors.white,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    border: Border.all(
                      color: isDark ? AppColors.darkBorder : AppColors.gray200,
                    ),
                    boxShadow: AppTheme.shadowLow,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 8,
                            height: 36,
                            decoration: BoxDecoration(
                              color: primaryColor,
                              borderRadius: BorderRadius.circular(AppSpacing.radiusXs),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.s3),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  geofence.name,
                                  style: AppTypography.headingLg(
                                    color: isDark ? AppColors.gray50 : AppColors.gray900,
                                  ),
                                ),
                                Text(
                                  geofence.siteName,
                                  style: AppTypography.bodySm(
                                    color: isDark ? AppColors.gray400 : AppColors.gray500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: geofence.isActive
                                  ? AppColors.success500.withValues(alpha: 0.12)
                                  : AppColors.gray200.withValues(alpha: 0.5),
                              borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 6,
                                  height: 6,
                                  decoration: BoxDecoration(
                                    color: geofence.isActive ? AppColors.success500 : AppColors.gray400,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  geofence.isActive ? 'Active' : 'Inactive',
                                  style: AppTypography.label(
                                    color: geofence.isActive ? AppColors.success700 : AppColors.gray600,
                                  ).copyWith(fontSize: 11),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.s4),
                      Text(
                        geofence.description,
                        style: AppTypography.body(
                          color: isDark ? AppColors.gray300 : AppColors.gray600,
                        ),
                      ),
                    ],
                  ),
                ),
              ).animate().fadeIn(duration: 300.ms).slideY(begin: 0.1, end: 0),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.s4)),

            // ─── Compliance & Quick Stats Row ────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Compliance Gauge Panel
                    Expanded(
                      flex: 4,
                      child: Container(
                        height: 180,
                        padding: AppSpacing.cardPaddingCompact,
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.darkSurface : AppColors.white,
                          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                          border: Border.all(
                            color: isDark ? AppColors.darkBorder : AppColors.gray200,
                          ),
                          boxShadow: AppTheme.shadowLow,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'COMPLIANCE RATE',
                              style: AppTypography.labelCaps(
                                color: isDark ? AppColors.gray400 : AppColors.gray500,
                              ).copyWith(fontSize: 10),
                            ),
                            const SizedBox(height: AppSpacing.s3),
                            Expanded(
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  SizedBox(
                                    width: 100,
                                    height: 100,
                                    child: CustomPaint(
                                      painter: _RadialGaugePainter(
                                        percentage: geofence.complianceRate,
                                        activeColor: geofence.complianceRate >= 90
                                            ? AppColors.success500
                                            : geofence.complianceRate >= 70
                                                ? AppColors.amber500
                                                : AppColors.danger500,
                                        trackColor: isDark ? AppColors.darkBorder : AppColors.gray100,
                                      ),
                                    ),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        '${geofence.complianceRate.toStringAsFixed(1)}%',
                                        style: AppTypography.headingXl(
                                          color: isDark ? AppColors.gray50 : AppColors.gray900,
                                        ),
                                      ),
                                      Text(
                                        geofence.complianceRate >= 90
                                            ? 'Excellent'
                                            : geofence.complianceRate >= 70
                                                ? 'Warning'
                                                : 'Critical',
                                        style: AppTypography.caption(
                                          color: geofence.complianceRate >= 90
                                              ? AppColors.success500
                                              : geofence.complianceRate >= 70
                                                  ? AppColors.amber500
                                                  : AppColors.danger500,
                                        ).copyWith(fontWeight: FontWeight.bold, fontSize: 10),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.s3),

                    // Quick Stats Column
                    Expanded(
                      flex: 5,
                      child: SizedBox(
                        height: 180,
                        child: Column(
                          children: [
                            Expanded(
                              child: MetricCard(
                                label: 'Violations Today',
                                value: '${geofence.violationsToday}',
                                accentColor: AppColors.dangerRose,
                                icon: Icons.error_outline_rounded,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.s3),
                            Expanded(
                              child: MetricCard(
                                label: 'Assigned Roster',
                                value: '${geofence.assignedEmployeeIds.length} members',
                                accentColor: primaryColor,
                                icon: Icons.badge_outlined,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ).animate(delay: 100.ms).fadeIn(duration: 350.ms),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.s4)),

            // ─── 7-Day Compliance History (Bar Chart) ────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4),
                child: Container(
                  padding: AppSpacing.cardPadding,
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkSurface : AppColors.white,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    border: Border.all(
                      color: isDark ? AppColors.darkBorder : AppColors.gray200,
                    ),
                    boxShadow: AppTheme.shadowLow,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '7-DAY VIOLATION TREND',
                        style: AppTypography.labelCaps(
                          color: isDark ? AppColors.gray400 : AppColors.gray500,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.s5),
                      SizedBox(
                        height: 140,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: <dynamic>[].map((trend) {
                            // Scale down for visual appeal in bar chart
                            final violationsCount = trend['violations'] as int;
                            final maxViolations = 8.0;
                            final heightPercent = math.min(1.0, violationsCount / maxViolations);

                            return Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                // Count label
                                Text(
                                  '$violationsCount',
                                  style: AppTypography.caption(
                                    color: violationsCount > 0
                                        ? (isDark ? AppColors.gray200 : AppColors.gray700)
                                        : (isDark ? AppColors.gray500 : AppColors.gray400),
                                  ).copyWith(
                                    fontWeight: violationsCount > 0 ? FontWeight.bold : FontWeight.normal,
                                    fontSize: 10,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                // Bar
                                Expanded(
                                  child: Container(
                                    width: 24,
                                    alignment: Alignment.bottomCenter,
                                    child: FractionallySizedBox(
                                      heightFactor: math.max(0.08, heightPercent),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            begin: Alignment.topCenter,
                                            end: Alignment.bottomCenter,
                                            colors: [
                                              violationsCount > 2
                                                  ? AppColors.dangerRose
                                                  : (violationsCount > 0 ? AppColors.amber500 : primaryColor),
                                              (violationsCount > 0
                                                      ? (violationsCount > 2 ? AppColors.danger500 : AppColors.amber500)
                                                      : primaryColor)
                                                  .withValues(alpha: 0.4),
                                            ],
                                          ),
                                          borderRadius: const BorderRadius.only(
                                            topLeft: Radius.circular(AppSpacing.radiusXs),
                                            topRight: Radius.circular(AppSpacing.radiusXs),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                // Day label
                                Text(
                                  trend['day'] as String,
                                  style: AppTypography.caption(
                                    color: isDark ? AppColors.gray400 : AppColors.gray500,
                                  ).copyWith(fontSize: 11),
                                ),
                              ],
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                ),
              ).animate(delay: 150.ms).fadeIn(duration: 350.ms),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.s4)),

            // ─── Assigned Employees & Top Violators ──────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4),
                child: Container(
                  padding: AppSpacing.cardPadding,
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkSurface : AppColors.white,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    border: Border.all(
                      color: isDark ? AppColors.darkBorder : AppColors.gray200,
                    ),
                    boxShadow: AppTheme.shadowLow,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'ASSIGNED TEAM MEMBERS',
                        style: AppTypography.labelCaps(
                          color: isDark ? AppColors.gray400 : AppColors.gray500,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.s4),
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: geofence.assignedEmployeeIds.length,
                        separatorBuilder: (context, index) => Divider(
                          color: isDark ? AppColors.darkBorder : AppColors.gray100,
                          height: AppSpacing.s4,
                        ),
                        itemBuilder: (context, index) {
                          final empId = geofence.assignedEmployeeIds[index];
                          // Match employee details
                          final emp = (ref.watch(teamMembersProvider('default-team')).valueOrNull ?? []).firstWhere(
                            (e) => e.id == empId,
                            orElse: () => (ref.watch(employeeDetailsProvider('current')).valueOrNull ?? const EmployeeModel(id: '', name: '', role: '', team: '', avatarInitials: '', avatarColor: Color(0x00000000), status: EmployeeStatus.offline, lastSeen: '', attendancePercent: 0, hoursToday: 0, tasksCompleted: 0, checkInTime: '', isCheckedIn: false, batteryPercent: 0, gpsEnabled: false)),
                          );

                          // Count violations by this employee in this geofence
                          final empBreaches = geofenceViolations
                              .where((v) => v.employeeId == emp.id)
                              .length;

                          return Row(
                            children: [
                              AppAvatar(
                                initials: emp.avatarInitials,
                                color: emp.avatarColor,
                                size: 36,
                                status: emp.status,
                                showStatusRing: true,
                              ),
                              const SizedBox(width: AppSpacing.s3),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      emp.name,
                                      style: AppTypography.bodyMedium(
                                        color: isDark ? AppColors.gray50 : AppColors.gray900,
                                      ),
                                    ),
                                    Text(
                                      emp.role,
                                      style: AppTypography.caption(
                                        color: isDark ? AppColors.gray400 : AppColors.gray500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (empBreaches > 0)
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: AppColors.dangerRose.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                                  ),
                                  child: Text(
                                    '$empBreaches breach${empBreaches > 1 ? 'es' : ''}',
                                    style: AppTypography.caption(
                                      color: AppColors.dangerRose,
                                    ).copyWith(fontWeight: FontWeight.bold, fontSize: 10),
                                  ),
                                )
                              else
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: AppColors.success500.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                                  ),
                                  child: Text(
                                    'Compliant',
                                    style: AppTypography.caption(
                                      color: AppColors.success500,
                                    ).copyWith(fontSize: 10),
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ).animate(delay: 200.ms).fadeIn(duration: 350.ms),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.s4)),

            // ─── Recent Violations Timeline ──────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4),
                child: Container(
                  padding: AppSpacing.cardPadding,
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkSurface : AppColors.white,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    border: Border.all(
                      color: isDark ? AppColors.darkBorder : AppColors.gray200,
                    ),
                    boxShadow: AppTheme.shadowLow,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'RECENT GEOCLIANCE BREACHES',
                        style: AppTypography.labelCaps(
                          color: isDark ? AppColors.gray400 : AppColors.gray500,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.s4),
                      geofenceViolations.isEmpty
                          ? Padding(
                              padding: const EdgeInsets.symmetric(vertical: AppSpacing.s6),
                              child: Center(
                                child: Text(
                                  'No violations recorded for this zone.',
                                  style: AppTypography.body(
                                    color: isDark ? AppColors.gray400 : AppColors.gray500,
                                  ),
                                ),
                              ),
                            )
                          : ListView.separated(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: geofenceViolations.length,
                              separatorBuilder: (context, index) => Divider(
                                color: isDark ? AppColors.darkBorder : AppColors.gray100,
                                height: AppSpacing.s4,
                              ),
                              itemBuilder: (context, index) {
                                final breach = geofenceViolations[index];
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        AppAvatar(
                                          initials: breach.employeeInitials,
                                          color: breach.employeeColor,
                                          size: 28,
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            breach.employeeName,
                                            style: AppTypography.bodyMedium(
                                              color: isDark ? AppColors.gray50 : AppColors.gray900,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          breach.timestamp,
                                          style: AppTypography.caption(
                                            color: isDark ? AppColors.gray400 : AppColors.gray500,
                                          ).copyWith(fontSize: 10),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Duration outside:',
                                          style: AppTypography.caption(
                                            color: isDark ? AppColors.gray400 : AppColors.gray500,
                                          ),
                                        ),
                                        Text(
                                          breach.durationOutside,
                                          style: AppTypography.caption(
                                            color: AppColors.dangerRose,
                                          ).copyWith(fontWeight: FontWeight.bold),
                                        ),
                                      ],
                                    ),
                                    if (breach.notes != null) ...[
                                      const SizedBox(height: 4),
                                      Container(
                                        padding: const EdgeInsets.all(8),
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          color: isDark ? AppColors.darkBg : AppColors.gray50,
                                          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                                        ),
                                        child: Text(
                                          breach.notes!,
                                          style: AppTypography.caption(
                                            color: isDark ? AppColors.gray400 : AppColors.gray600,
                                          ),
                                        ),
                                      ),
                                    ]
                                  ],
                                );
                              },
                            ),
                    ],
                  ),
                ),
              ).animate(delay: 250.ms).fadeIn(duration: 350.ms),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.s16)),
          ],
        ),
      ),
    );
  }
}

// ─── Custom Radial Gauge Painter ─────────────────────────────────────────────

class _RadialGaugePainter extends CustomPainter {
  final double percentage;
  final Color activeColor;
  final Color trackColor;

  _RadialGaugePainter({
    required this.percentage,
    required this.activeColor,
    required this.trackColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width / 2, size.height / 2);
    final strokeWidth = 8.0;

    // Track arc (240 degrees from 150 to 390 degrees)
    final startAngle = 150 * math.pi / 180;
    final sweepAngle = 240 * math.pi / 180;

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - strokeWidth / 2),
      startAngle,
      sweepAngle,
      false,
      trackPaint,
    );

    // Active progress arc
    final progressSweepAngle = (percentage / 100) * sweepAngle;

    final progressPaint = Paint()
      ..color = activeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - strokeWidth / 2),
      startAngle,
      progressSweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
