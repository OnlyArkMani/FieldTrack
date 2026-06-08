import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_theme.dart';
import '../providers/employee_provider.dart';
import '../../auth/providers/auth_provider.dart';
import '../../../shared/widgets/app_avatar.dart';
import '../../../shared/widgets/status_chip.dart';
// Keep for EmployeeStatus enum

class EmployeeProfileScreen extends ConsumerWidget {
  const EmployeeProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final profileState = ref.watch(employeeProfileProvider('me')); // 'me' maps to current user

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.gray50,
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.edit_rounded, size: 20),
            tooltip: 'Edit profile',
          ),
        ],
      ),
      body: profileState.when(
        data: (emp) {
          // Map backend status to EmployeeStatus for UI presentation
          final statusEnum = emp.status == 'ACTIVE' ? EmployeeStatus.active : EmployeeStatus.offline;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.s4),
            child: Column(
              children: [
                // ── Profile header card ─────────────────────────────
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppSpacing.s5),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF4F46E5), Color(0xFF6366F1)],
                    ),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    boxShadow: AppTheme.shadowPrimary,
                  ),
                  child: Column(
                    children: [
                      AppAvatar(
                        initials: '${emp.firstName[0]}${emp.lastName[0]}'.toUpperCase(),
                        color: AppColors.white,
                        size: AppSpacing.avatar2xl,
                        status: statusEnum,
                        showStatusRing: true,
                      ),
                      const SizedBox(height: AppSpacing.s3),
                      Text(
                        '${emp.firstName} ${emp.lastName}',
                        style: AppTypography.headingLg(color: AppColors.white),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${emp.role} · ${emp.teamId ?? 'No Team'}',
                        style: AppTypography.body(
                          color: AppColors.white.withValues(alpha: 0.8),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.s2),
                      Text(
                        emp.id,
                        style: AppTypography.mono(
                          color: AppColors.white.withValues(alpha: 0.6),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.s4),
                      StatusChip(status: statusEnum),
                    ],
                  ),
                )
                    .animate()
                    .fadeIn(duration: 400.ms)
                    .slideY(begin: -0.1, end: 0),

                const SizedBox(height: AppSpacing.s4),

                // ── Stats row ───────────────────────────────────────
                Row(
                  children: [
                    Expanded(
                      child: _StatCard(
                        label: 'Attendance',
                        value: 'N/A', // Wire to reports later
                        icon: Icons.calendar_today_rounded,
                        color: AppColors.success500,
                        isDark: isDark,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.s3),
                    Expanded(
                      child: _StatCard(
                        label: 'Tasks Done',
                        value: 'N/A', // Wire to tasks later
                        icon: Icons.task_alt_rounded,
                        color: AppColors.primary600,
                        isDark: isDark,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.s3),
                    Expanded(
                      child: _StatCard(
                        label: 'Hours Today',
                        value: 'N/A', // Wire to reports later
                        icon: Icons.access_time_rounded,
                        color: AppColors.amber500,
                        isDark: isDark,
                      ),
                    ),
                  ],
                ).animate(delay: 100.ms).fadeIn(duration: 400.ms),

                const SizedBox(height: AppSpacing.s4),

                // ── Settings list ───────────────────────────────────
                Container(
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkSurface : AppColors.white,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    border: Border.all(
                      color: isDark ? AppColors.darkBorder : AppColors.gray200,
                    ),
                  ),
                  child: Column(
                    children: [
                      _SettingsRow(
                        icon: Icons.notifications_rounded,
                        label: 'Notifications',
                        isDark: isDark,
                        onTap: () {},
                      ),
                      _Divider(isDark: isDark),
                      _SettingsRow(
                        icon: Icons.fingerprint_rounded,
                        label: 'Biometric Login',
                        isDark: isDark,
                        trailing: Switch(value: true, onChanged: (_) {}),
                        onTap: () {},
                      ),
                      _Divider(isDark: isDark),
                      _SettingsRow(
                        icon: Icons.language_rounded,
                        label: 'Language',
                        isDark: isDark,
                        subtitle: 'English',
                        onTap: () {},
                      ),
                      _Divider(isDark: isDark),
                      _SettingsRow(
                        icon: Icons.dark_mode_rounded,
                        label: 'Dark Mode',
                        isDark: isDark,
                        trailing: Switch(value: isDark, onChanged: (_) {}),
                        onTap: () {},
                      ),
                      _Divider(isDark: isDark),
                      _SettingsRow(
                        icon: Icons.help_rounded,
                        label: 'Help & Support',
                        isDark: isDark,
                        onTap: () {},
                      ),
                      _Divider(isDark: isDark),
                      _SettingsRow(
                        icon: Icons.logout_rounded,
                        label: 'Sign Out',
                        isDark: isDark,
                        isDestructive: true,
                        onTap: () {
                          ref.read(authProvider.notifier).logout();
                        },
                      ),
                    ],
                  ),
                ).animate(delay: 200.ms).fadeIn(duration: 400.ms),

                const SizedBox(height: AppSpacing.s8),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, st) => Center(child: Text('Error loading profile: $err')),
      ),
    );
  }
}

// ── Stat Card ──────────────────────────────────────────────────────────────

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final bool isDark;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s3),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.white,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.gray200,
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 18, color: color),
          ),
          const SizedBox(height: AppSpacing.s2),
          Text(
            value,
            style: AppTypography.headingLg(
              color: isDark ? AppColors.gray50 : AppColors.gray900,
            ),
          ),
          Text(
            label,
            style: AppTypography.caption(
              color: isDark ? AppColors.gray400 : AppColors.gray500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// ── Settings Row ───────────────────────────────────────────────────────────

class _SettingsRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? subtitle;
  final bool isDark;
  final bool isDestructive;
  final Widget? trailing;
  final VoidCallback onTap;

  const _SettingsRow({
    required this.icon,
    required this.label,
    required this.isDark,
    this.subtitle,
    this.isDestructive = false,
    this.trailing,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final labelColor = isDestructive
        ? AppColors.dangerRose
        : (isDark ? AppColors.gray300 : AppColors.gray700);

    final iconColor = isDestructive
        ? AppColors.dangerRose
        : (isDark ? AppColors.gray400 : AppColors.gray500);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s4,
          vertical: AppSpacing.s4,
        ),
        child: Row(
          children: [
            // Leading icon
            Icon(icon, size: 20, color: iconColor),
            const SizedBox(width: AppSpacing.s3),

            // Label + optional subtitle
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: AppTypography.body(color: labelColor),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle!,
                      style: AppTypography.caption(
                        color: isDark
                            ? AppColors.gray500
                            : AppColors.gray400,
                      ),
                    ),
                  ],
                ],
              ),
            ),

            // Trailing widget or chevron
            trailing ??
                Icon(
                  Icons.chevron_right_rounded,
                  size: 20,
                  color: isDark ? AppColors.gray600 : AppColors.gray300,
                ),
          ],
        ),
      ),
    );
  }
}

// ── Divider helper ─────────────────────────────────────────────────────────

class _Divider extends StatelessWidget {
  final bool isDark;
  const _Divider({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: 1,
      thickness: 1,
      color: isDark ? AppColors.darkBorder : AppColors.gray200,
    );
  }
}
