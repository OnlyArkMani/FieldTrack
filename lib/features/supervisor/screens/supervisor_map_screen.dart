import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/models/employee_model.dart';
import '../../../shared/widgets/status_chip.dart';
import '../../../shared/widgets/app_avatar.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../tracking/presentation/providers/tracking_provider.dart';

class SupervisorMapScreen extends ConsumerWidget {
  const SupervisorMapScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final liveLocations = ref.watch(lastKnownLocationProvider('00000000-0000-0000-0000-000000000001'));

    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            color: isDark ? const Color(0xFF1A1F2E) : const Color(0xFFE8EDF2),
            child: CustomPaint(painter: _MapPainter(isDark: isDark)),
          ),
          // Team pins
          ...[].asMap().entries.map((entry) {
            final i = entry.key;
            final member = entry.value;
            final positions = [
              const Offset(0.3, 0.4), const Offset(0.6, 0.35),
              const Offset(0.45, 0.6), const Offset(0.7, 0.65),
              const Offset(0.25, 0.7),
            ];
            final pos = i < positions.length ? positions[i] : const Offset(0.5, 0.5);
            return Positioned(
              left: MediaQuery.of(context).size.width * pos.dx - 20,
              top: MediaQuery.of(context).size.height * pos.dy - 20,
              child: GestureDetector(
                onTap: () => _showMemberSheet(context, member, isDark),
                child: AppAvatar(
                  initials: member.avatarInitials,
                  color: member.avatarColor,
                  size: 40,
                  status: member.status,
                  showStatusRing: true,
                ),
              ),
            );
          }),
          // Top controls
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.s4),
              child: Column(
                children: [
                  // Search/filter bar
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.darkSurface : AppColors.white,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                      border: Border.all(
                        color: isDark ? AppColors.darkBorder : AppColors.white.withValues(alpha: 0.5),
                        width: 1.5,
                      ),
                      boxShadow: AppTheme.shadowMedium,
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.search, size: 18, color: isDark ? AppColors.gray400 : AppColors.gray500),
                        const SizedBox(width: 8),
                        Text('Search team members...', style: AppTypography.body(color: isDark ? AppColors.gray400 : AppColors.gray400)),
                        const Spacer(),
                        Container(width: 1, height: 16, color: isDark ? AppColors.darkBorder : AppColors.gray200),
                        const SizedBox(width: 8),
                        Icon(Icons.tune_rounded, size: 18, color: isDark ? AppColors.gray400 : AppColors.gray500),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.s3),
                  // Status filter pills
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _FilterPill(label: 'All (${[].length})', isSelected: true, isDark: isDark),
                        _FilterPill(label: 'Active', isSelected: false, isDark: isDark),
                        _FilterPill(label: 'Idle', isSelected: false, isDark: isDark),
                        _FilterPill(label: 'Offline', isSelected: false, isDark: isDark),
                        _FilterPill(label: 'Breach', isSelected: false, isDark: isDark),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showMemberSheet(BuildContext context, EmployeeModel member, bool isDark) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : AppColors.white.withValues(alpha: 0.95),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(AppSpacing.radiusXl),
            topRight: Radius.circular(AppSpacing.radiusXl),
          ),
          border: Border(
            top: BorderSide(
              color: isDark ? AppColors.darkBorder : AppColors.white.withValues(alpha: 0.5),
              width: 1.5,
            ),
          ),
          boxShadow: AppTheme.shadowOverlay,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36, height: 4,
              decoration: BoxDecoration(color: isDark ? AppColors.darkBorderStrong : AppColors.gray300, borderRadius: BorderRadius.circular(99)),
            ),
            const SizedBox(height: AppSpacing.s4),
            Row(
              children: [
                AppAvatar(initials: member.avatarInitials, color: member.avatarColor, size: 48, status: member.status, showStatusRing: true),
                const SizedBox(width: AppSpacing.s3),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(member.name, style: AppTypography.headingLg(color: isDark ? AppColors.gray50 : AppColors.gray900)),
                      Text(member.role, style: AppTypography.body(color: isDark ? AppColors.gray400 : AppColors.gray600)),
                    ],
                  ),
                ),
                StatusChip(status: member.status),
              ],
            ),
            const SizedBox(height: AppSpacing.s4),
            Row(
              children: [
                Icon(Icons.location_on_rounded, size: 16, color: isDark ? AppColors.gray400 : AppColors.gray500),
                const SizedBox(width: 6),
                Text(member.currentLocation ?? 'Unknown', style: AppTypography.body(color: isDark ? AppColors.gray300 : AppColors.gray700)),
              ],
            ),
            const SizedBox(height: AppSpacing.s2),
            Row(
              children: [
                Icon(Icons.business_rounded, size: 16, color: isDark ? AppColors.gray400 : AppColors.gray500),
                const SizedBox(width: 6),
                Text(member.assignedSite ?? 'No site assigned', style: AppTypography.body(color: isDark ? AppColors.gray300 : AppColors.gray700)),
              ],
            ),
            const SizedBox(height: AppSpacing.s5),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.notifications_rounded, size: 16),
                    label: const Text('Ping'),
                  ),
                ),
                const SizedBox(width: AppSpacing.s3),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.person_rounded, size: 16),
                    label: const Text('View Profile'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterPill extends ConsumerWidget {
  final String label;
  final bool isSelected;
  final bool isDark;
  const _FilterPill({required this.label, required this.isSelected, required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final liveLocations = ref.watch(lastKnownLocationProvider('00000000-0000-0000-0000-000000000001'));

    return Container(
      margin: const EdgeInsets.only(right: AppSpacing.s2),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary600 : (isDark ? AppColors.darkSurface : AppColors.white.withValues(alpha: 0.6)),
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
        border: Border.all(color: isSelected ? AppColors.primary600 : (isDark ? AppColors.darkBorder : AppColors.white.withValues(alpha: 0.5))),
        boxShadow: isSelected ? AppTheme.shadowPrimary : AppTheme.shadowLow,
      ),
      child: Text(
        label,
        style: AppTypography.label(color: isSelected ? AppColors.white : (isDark ? AppColors.gray300 : AppColors.gray700)),
      ),
    );
  }
}

class _MapPainter extends CustomPainter {
  final bool isDark;
  _MapPainter({required this.isDark});
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = (isDark ? Colors.white : Colors.black).withValues(alpha: 0.04)..strokeWidth = 1;
    for (double x = 0; x < size.width; x += 40) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += 40) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
    final road = Paint()..color = (isDark ? AppColors.darkBorderStrong : AppColors.gray300)..strokeWidth = 3..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(0, size.height * 0.5), Offset(size.width, size.height * 0.5), road);
    canvas.drawLine(Offset(size.width * 0.4, 0), Offset(size.width * 0.4, size.height), road);
  }
  @override
  bool shouldRepaint(_MapPainter old) => false;
}
