import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_theme.dart';

import '../../../shared/widgets/app_avatar.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../tracking/presentation/providers/tracking_provider.dart';

class AdminMapScreen extends ConsumerWidget {
  const AdminMapScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final liveLocations = ref.watch(lastKnownLocationProvider('00000000-0000-0000-0000-000000000001'));

    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: Stack(
        children: [
          // Map background
          Container(
            width: double.infinity,
            height: double.infinity,
            color: isDark ? const Color(0xFF1A1F2E) : const Color(0xFFE8EDF2),
            child: CustomPaint(painter: _AdminMapPainter(isDark: isDark)),
          ),

          // Team member pins
          ...[].asMap().entries.map((entry) {
            const positions = [
              Offset(0.2, 0.3),
              Offset(0.5, 0.4),
              Offset(0.7, 0.3),
              Offset(0.35, 0.65),
              Offset(0.75, 0.6),
              Offset(0.55, 0.7),
            ];
            final pos = entry.key < positions.length
                ? positions[entry.key]
                : const Offset(0.5, 0.5);
            return Positioned(
              left: MediaQuery.of(context).size.width * pos.dx - 20,
              top: MediaQuery.of(context).size.height * pos.dy - 20,
              child: AppAvatar(
                initials: entry.value.avatarInitials,
                color: entry.value.avatarColor,
                size: 40,
                status: entry.value.status,
                showStatusRing: true,
              ),
            );
          }),

          // Search bar overlay
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.s4),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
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
                          Icon(
                            Icons.search,
                            size: 18,
                            color: isDark ? AppColors.gray400 : AppColors.gray500,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Search employees or sites...',
                            style: AppTypography.body(
                              color: isDark ? AppColors.gray400 : AppColors.gray400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s2),
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.darkSurface : AppColors.white,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isDark ? AppColors.darkBorder : AppColors.white.withValues(alpha: 0.5),
                        width: 1.5,
                      ),
                      boxShadow: AppTheme.shadowMedium,
                    ),
                    child: Icon(
                      Icons.layers_rounded,
                      size: 20,
                      color: isDark ? AppColors.gray300 : AppColors.gray600,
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
}

class _AdminMapPainter extends CustomPainter {
  final bool isDark;
  _AdminMapPainter({required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final grid = Paint()
      ..color = (isDark ? Colors.white : Colors.black).withValues(alpha: 0.04)
      ..strokeWidth = 1;

    for (double x = 0; x < size.width; x += 40) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), grid);
    }
    for (double y = 0; y < size.height; y += 40) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }

    final road = Paint()
      ..color = isDark ? AppColors.darkBorderStrong : AppColors.gray300
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      Offset(0, size.height * 0.5),
      Offset(size.width, size.height * 0.5),
      road,
    );
    canvas.drawLine(
      Offset(size.width * 0.4, 0),
      Offset(size.width * 0.4, size.height),
      road,
    );
    canvas.drawLine(
      Offset(size.width * 0.7, 0),
      Offset(size.width * 0.7, size.height * 0.5),
      road,
    );
  }

  @override
  bool shouldRepaint(_AdminMapPainter old) => false;
}
