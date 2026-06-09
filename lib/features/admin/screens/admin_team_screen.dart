import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_theme.dart';

import '../../../shared/models/employee_model.dart';
import '../../supervisor/presentation/providers/supervisor_provider.dart';
import '../../../shared/widgets/app_avatar.dart';
import '../../../shared/widgets/status_chip.dart';

class AdminTeamScreen extends ConsumerWidget {
  const AdminTeamScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.gray50,
      appBar: AppBar(
        title: const Text('Team'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.person_add_rounded, size: 20),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.tune_rounded, size: 20),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search field
          Padding(
            padding: const EdgeInsets.all(AppSpacing.s4),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search employees...',
                prefixIcon: const Icon(Icons.search, size: 20),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                  borderSide: BorderSide(
                    color: isDark ? AppColors.darkBorder : AppColors.gray200,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                  borderSide: BorderSide(
                    color: isDark ? AppColors.darkBorder : AppColors.gray200,
                  ),
                ),
                filled: true,
                fillColor: isDark ? AppColors.darkSurface : AppColors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 10),
              ),
            ),
          ),

          // Employee list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4),
              itemCount: (ref.watch(teamMembersProvider('default-team')).valueOrNull ?? []).length,
              itemBuilder: (context, index) {
                final member = (ref.watch(teamMembersProvider('default-team')).valueOrNull ?? [])[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.s2),
                  child: _EmployeeCard(member: member, isDark: isDark)
                      .animate(delay: Duration(milliseconds: index * 60))
                      .fadeIn(duration: 300.ms)
                      .slideY(begin: 0.05, end: 0),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _EmployeeCard extends ConsumerWidget {
  final EmployeeModel member;
  final bool isDark;

  const _EmployeeCard({required this.member, required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: AppSpacing.listRowPadding,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.white,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.gray200),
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
                Text(
                  member.name,
                  style: AppTypography.bodyMedium(
                    color: isDark ? AppColors.gray100 : AppColors.gray900,
                  ),
                ),
                Text(
                  '${member.role} · ${member.team}',
                  style: AppTypography.bodySm(
                    color: isDark ? AppColors.gray400 : AppColors.gray600,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              StatusChip(status: member.status, size: ChipSize.sm),
              const SizedBox(height: 4),
              Row(
                children: [
                  Icon(
                    Icons.battery_std_rounded,
                    size: 12,
                    color: member.batteryPercent < 30
                        ? AppColors.dangerRose
                        : (isDark ? AppColors.gray400 : AppColors.gray500),
                  ),
                  Text(
                    '${member.batteryPercent}%',
                    style: AppTypography.caption(
                      color: isDark ? AppColors.gray400 : AppColors.gray500,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(width: AppSpacing.s2),
          Icon(
            Icons.chevron_right_rounded,
            size: 18,
            color: isDark ? AppColors.gray600 : AppColors.gray300,
          ),
        ],
      ),
    );
  }
}
