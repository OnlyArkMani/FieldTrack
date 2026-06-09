import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_theme.dart';

import '../../../shared/models/employee_model.dart';
import '../presentation/providers/supervisor_provider.dart';
import '../../../shared/widgets/status_chip.dart';
import '../../../shared/widgets/app_avatar.dart';
import '../../../shared/widgets/notification_card.dart';

class SupervisorDashboardScreen extends ConsumerWidget {
  const SupervisorDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.gray50,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.s4),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Team Overview', style: AppTypography.display(color: isDark ? AppColors.gray50 : AppColors.gray900)),
                          Text('Tuesday, June 3 · ${<dynamic>[]} members', style: AppTypography.body(color: isDark ? AppColors.gray400 : AppColors.gray600)),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : AppColors.white,
                        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.gray200),
                      ),
                      child: Row(
                        children: [
                          Text('My Team', style: AppTypography.bodyMedium(color: isDark ? AppColors.gray100 : AppColors.gray900)),
                          const SizedBox(width: 4),
                          Icon(Icons.keyboard_arrow_down_rounded, size: 16, color: isDark ? AppColors.gray400 : AppColors.gray500),
                        ],
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 400.ms),
            ),

            // KPI strip
            SliverToBoxAdapter(
              child: SizedBox(
                height: 100,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4),
                  children: [
                    _KPICard(label: 'On Field', value: '${<dynamic>[]}', color: AppColors.success500, icon: Icons.person_pin_rounded, isDark: isDark),
                    _KPICard(label: 'Checked In', value: '9', color: AppColors.primary600, icon: Icons.check_circle_rounded, isDark: isDark),
                    _KPICard(label: 'Missing', value: '2', color: AppColors.dangerRose, icon: Icons.cancel_rounded, isDark: isDark),
                    _KPICard(label: 'On Break', value: '1', color: AppColors.amber500, icon: Icons.coffee_rounded, isDark: isDark),
                  ],
                ),
              ).animate(delay: 100.ms).fadeIn(),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.s4)),

            // Alerts section
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text('Alerts', style: AppTypography.heading(color: isDark ? AppColors.gray50 : AppColors.gray900)),
                        const SizedBox(width: AppSpacing.s2),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(color: AppColors.dangerRose, borderRadius: BorderRadius.circular(AppSpacing.radiusFull)),
                          child: Text('2', style: AppTypography.caption(color: AppColors.white).copyWith(fontWeight: FontWeight.w700)),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.s3),
                    ...<dynamic>[].where((a) => a.requiresAction).map(
                      (alert) => Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.s2),
                        child: NotificationCard(alert: alert),
                      ),
                    ),
                  ],
                ),
              ).animate(delay: 200.ms).fadeIn(),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.s4)),

            // Team list header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Live Team Status', style: AppTypography.heading(color: isDark ? AppColors.gray50 : AppColors.gray900)),
                    TextButton(onPressed: () {}, child: Text('View All', style: AppTypography.bodySm(color: AppColors.primary600))),
                  ],
                ),
              ).animate(delay: 250.ms).fadeIn(),
            ),

            // Team list
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final member = (ref.watch(teamMembersProvider('default-team')).valueOrNull ?? [])[index];
                  return Padding(
                    padding: const EdgeInsets.fromLTRB(AppSpacing.s4, 0, AppSpacing.s4, AppSpacing.s2),
                    child: _TeamMemberRow(member: member, isDark: isDark)
                        .animate(delay: Duration(milliseconds: 300 + index * 60))
                        .fadeIn(duration: 300.ms)
                        .slideX(begin: 0.05, end: 0),
                  );
                },
                childCount: (ref.watch(teamMembersProvider('default-team')).valueOrNull ?? []).length,
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.s8)),
          ],
        ),
      ),
    );
  }
}

class _KPICard extends ConsumerWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;
  final bool isDark;
  const _KPICard({required this.label, required this.value, required this.color, required this.icon, required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      width: 120,
      margin: const EdgeInsets.only(right: AppSpacing.s3),
      padding: const EdgeInsets.all(AppSpacing.s4),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.white,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.white.withValues(alpha: 0.5),
          width: 1.5,
        ),
        boxShadow: AppTheme.shadowLow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(height: AppSpacing.s2),
          Text(value, style: AppTypography.headingXl(color: color)),
          Text(label, style: AppTypography.caption(color: isDark ? AppColors.gray400 : AppColors.gray500)),
        ],
      ),
    );
  }
}

class _TeamMemberRow extends ConsumerWidget {
  final EmployeeModel member;
  final bool isDark;
  const _TeamMemberRow({required this.member, required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: AppSpacing.listRowPadding,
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
          AppAvatar(
            initials: member.avatarInitials,
            color: member.avatarColor,
            size: AppSpacing.avatarMd,
            status: member.status,
            showStatusRing: true,
          ),
          const SizedBox(width: AppSpacing.s3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(member.name, style: AppTypography.bodyMedium(color: isDark ? AppColors.gray100 : AppColors.gray900)),
                Text(member.currentLocation ?? 'Unknown', style: AppTypography.bodySm(color: isDark ? AppColors.gray400 : AppColors.gray600)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              StatusChip(status: member.status, size: ChipSize.sm),
              const SizedBox(height: 4),
              Text(member.lastSeen, style: AppTypography.caption(color: isDark ? AppColors.gray500 : AppColors.gray400)),
            ],
          ),
          const SizedBox(width: AppSpacing.s2),
          Icon(Icons.chevron_right_rounded, size: 18, color: isDark ? AppColors.gray600 : AppColors.gray300),
        ],
      ),
    );
  }
}
