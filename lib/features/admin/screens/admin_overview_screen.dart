import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';

import '../../../shared/widgets/metric_card.dart';
import '../../../shared/widgets/notification_card.dart';
import '../../../shared/widgets/attendance_card.dart';

class AdminOverviewScreen extends ConsumerWidget {
  const AdminOverviewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.gray50,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Page header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.s6),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Overview',
                            style: AppTypography.display(
                              color: isDark ? AppColors.gray50 : AppColors.gray900,
                            ),
                          ),
                          Text(
                            'Tuesday, June 3, 2026',
                            style: AppTypography.body(
                              color: isDark ? AppColors.gray400 : AppColors.gray600,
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
                    const SizedBox(width: AppSpacing.s2),
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: AppColors.primary600.withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text('AD', style: AppTypography.label(color: AppColors.primary600)),
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 400.ms),
            ),

            // KPI cards grid
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s6),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: AppSpacing.s3,
                  crossAxisSpacing: AppSpacing.s3,
                  childAspectRatio: 1.5,
                ),
                delegate: SliverChildListDelegate([
                  MetricCard(
                    label: 'Active Today',
                    value: '${<dynamic>[]}',
                    delta: '+4% vs yesterday',
                    isDeltaPositive: true,
                    accentColor: AppColors.success500,
                    icon: Icons.person_pin_rounded,
                  ).animate(delay: 100.ms).fadeIn(duration: 300.ms),
                  MetricCard(
                    label: 'On Leave',
                    value: '${<dynamic>[]}',
                    accentColor: AppColors.amber500,
                    icon: Icons.beach_access_rounded,
                  ).animate(delay: 150.ms).fadeIn(duration: 300.ms),
                  MetricCard(
                    label: 'Breach Alerts',
                    value: '${<dynamic>[]}',
                    accentColor: AppColors.dangerRose,
                    icon: Icons.shield_rounded,
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppColors.dangerRose,
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: Text(
                        'High',
                        style: AppTypography.caption(color: AppColors.white)
                            .copyWith(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ).animate(delay: 200.ms).fadeIn(duration: 300.ms),
                  MetricCard(
                    label: 'Pending Approvals',
                    value: '${<dynamic>[]}',
                    accentColor: AppColors.info500,
                    icon: Icons.pending_actions_rounded,
                  ).animate(delay: 250.ms).fadeIn(duration: 300.ms),
                ]),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.s5)),

            // Attendance rate banner
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s6),
                child: Container(
                  padding: const EdgeInsets.all(AppSpacing.s5),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.primary600.withValues(alpha: 0.08),
                        AppColors.primary600.withValues(alpha: 0.02),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    border: Border.all(color: AppColors.primary600.withValues(alpha: 0.20)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'ATTENDANCE RATE',
                              style: AppTypography.labelCaps(color: AppColors.primary600),
                            ),
                            const SizedBox(height: AppSpacing.s2),
                            Text(
                              '${(0.0).toStringAsFixed(1)}%',
                              style: AppTypography.displayLg(
                                color: isDark ? AppColors.gray50 : AppColors.gray900,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.s1),
                            Text(
                              'This week · ${<dynamic>[]} total employees',
                              style: AppTypography.bodySm(
                                color: isDark ? AppColors.gray400 : AppColors.gray600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      _AttendanceDonut(rate: <dynamic>[]),
                    ],
                  ),
                ),
              ).animate(delay: 300.ms).fadeIn(duration: 400.ms),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.s5)),

            // Recent alerts header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Recent Alerts',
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
              ).animate(delay: 350.ms).fadeIn(),
            ),

            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final alert = <dynamic>[][index];
                  return Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.s6,
                      0,
                      AppSpacing.s6,
                      AppSpacing.s2,
                    ),
                    child: NotificationCard(alert: alert)
                        .animate(delay: Duration(milliseconds: 380 + index * 50))
                        .fadeIn(duration: 300.ms),
                  );
                },
                childCount: <dynamic>[].take(3).length,
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.s5)),

            // Today attendance header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Today Attendance',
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
              ).animate(delay: 450.ms).fadeIn(),
            ),

            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.s6,
                      0,
                      AppSpacing.s6,
                      AppSpacing.s2,
                    ),
                    child: AttendanceCard(
                      attendance: <dynamic>[][index],
                      isDark: isDark,
                    )
                        .animate(delay: Duration(milliseconds: 480 + index * 50))
                        .fadeIn(duration: 300.ms),
                  );
                },
                childCount: <dynamic>[].take(4).length,
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.s10)),
          ],
        ),
      ),
    );
  }
}

class _AttendanceDonut extends ConsumerWidget {
  final double rate;
  const _AttendanceDonut({required this.rate});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SizedBox(
      width: 80,
      height: 80,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CircularProgressIndicator(
            value: rate / 100,
            strokeWidth: 8,
            backgroundColor: AppColors.gray200,
            valueColor: const AlwaysStoppedAnimation(AppColors.primary600),
            strokeCap: StrokeCap.round,
          ),
          Text(
            '${rate.toInt()}%',
            style: AppTypography.label(color: AppColors.primary600),
          ),
        ],
      ),
    );
  }
}
