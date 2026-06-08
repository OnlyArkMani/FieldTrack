import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../shared/widgets/status_chip.dart';
import '../../../shared/models/mock_data.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../tracking/presentation/providers/tracking_provider.dart';

class EmployeeMapScreen extends ConsumerWidget {
  const EmployeeMapScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trackingState = ref.watch(lastKnownLocationProvider('00000000-0000-0000-0000-000000000001'));

    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.gray50,
      body: Stack(
        children: [
          // ── Map placeholder (full screen) ──────────────────────
          Container(
            width: double.infinity,
            height: double.infinity,
            color: isDark ? const Color(0xFF1A1F2E) : const Color(0xFFE8EDF2),
            child: CustomPaint(
              painter: _MapGridPainter(isDark: isDark),
            ),
          ),

          // ── Geofence ring (drawn behind the pin) ───────────────
          Center(
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.primary600.withValues(alpha: 0.5),
                  width: 2,
                ),
                color: AppColors.primary600.withValues(alpha: 0.08),
              ),
            ),
          ),

          // ── My location pin ────────────────────────────────────
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.primary600,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.white, width: 3),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary600.withValues(alpha: 0.4),
                        blurRadius: 16,
                        spreadRadius: 4,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      "ME",
                      style: AppTypography.label(color: AppColors.white),
                    ),
                  ),
                )
                    .animate(onPlay: (c) => c.repeat(reverse: true))
                    .scaleXY(
                      begin: 1.0,
                      end: 1.05,
                      duration: 1500.ms,
                      curve: Curves.easeInOut,
                    ),
                Container(
                  width: 2,
                  height: 12,
                  color: AppColors.primary600,
                ),
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.primary600,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
          ),

          // ── Top bar ────────────────────────────────────────────
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.s4),
              child: Row(
                children: [
                  // Live Location pill
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.darkSurface : AppColors.white,
                      borderRadius:
                          BorderRadius.circular(AppSpacing.radiusFull),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.10),
                          blurRadius: 12,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.my_location_rounded,
                          size: 16,
                          color: AppColors.primary600,
                        ),
                        const SizedBox(width: AppSpacing.s2),
                        Text(
                          'Live Location',
                          style: AppTypography.bodyMedium(
                            color: isDark
                                ? AppColors.gray100
                                : AppColors.gray900,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  // Layers button
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.darkSurface : AppColors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.10),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.layers_rounded,
                      size: 20,
                      color: isDark ? AppColors.gray300 : AppColors.gray600,
                    ),
                  ),
                ],
              ).animate().fadeIn(duration: 400.ms),
            ),
          ),

          // ── Bottom sheet ───────────────────────────────────────
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : AppColors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(AppSpacing.radiusXl),
                  topRight: Radius.circular(AppSpacing.radiusXl),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.12),
                    offset: const Offset(0, -4),
                    blurRadius: 24,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Handle
                  Center(
                    child: Container(
                      width: AppSpacing.bottomSheetHandleWidth,
                      height: AppSpacing.bottomSheetHandleHeight,
                      decoration: BoxDecoration(
                        color: isDark
                            ? AppColors.darkBorderStrong
                            : AppColors.gray300,
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusFull),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.s4),

                  // Current location row
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_rounded,
                        color: AppColors.primary600,
                        size: 20,
                      ),
                      const SizedBox(width: AppSpacing.s2),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Currently at',
                              style: AppTypography.caption(
                                color: isDark
                                    ? AppColors.gray400
                                    : AppColors.gray500,
                              ),
                            ),
                            Text(
                              trackingState.value?.latitude.toString() ?? 'Unknown Location',
                              style: AppTypography.heading(
                                color: isDark
                                    ? AppColors.gray50
                                    : AppColors.gray900,
                              ),
                            ),
                          ],
                        ),
                      ),
                      StatusChip(status: EmployeeStatus.active),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.s4),

                  // Info pills row
                  Row(
                    children: [
                      _InfoPill(
                        icon: Icons.shield_rounded,
                        label: 'Inside Zone',
                        color: AppColors.success500,
                        isDark: isDark,
                      ),
                      const SizedBox(width: AppSpacing.s2),
                      _InfoPill(
                        icon: Icons.timer_rounded,
                        label: '1h 23m in zone',
                        color: AppColors.primary600,
                        isDark: isDark,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.s4),

                  // Navigate CTA
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.navigation_rounded, size: 16),
                      label: const Text('Navigate to Next Site'),
                    ),
                  ),
                ],
              ),
            )
                .animate()
                .slideY(begin: 0.3, end: 0, duration: 400.ms, curve: Curves.easeOut),
          ),
        ],
      ),
    );
  }
}

// ── Info Pill ──────────────────────────────────────────────────────────────

class _InfoPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final bool isDark;

  const _InfoPill({
    required this.icon,
    required this.label,
    required this.color,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trackingState = ref.watch(lastKnownLocationProvider('00000000-0000-0000-0000-000000000001'));

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: AppTypography.caption(color: color)
                .copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

// ── Map Grid Painter ───────────────────────────────────────────────────────

class _MapGridPainter extends CustomPainter {
  final bool isDark;
  const _MapGridPainter({required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    // Grid lines
    final gridPaint = Paint()
      ..color = (isDark ? Colors.white : Colors.black).withValues(alpha: 0.04)
      ..strokeWidth = 1;

    const spacing = 40.0;
    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // Road lines
    final roadPaint = Paint()
      ..color = isDark ? AppColors.darkBorderStrong : AppColors.gray300
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      Offset(0, size.height * 0.5),
      Offset(size.width, size.height * 0.5),
      roadPaint,
    );
    canvas.drawLine(
      Offset(size.width * 0.4, 0),
      Offset(size.width * 0.4, size.height),
      roadPaint,
    );
    canvas.drawLine(
      Offset(size.width * 0.7, 0),
      Offset(size.width * 0.7, size.height * 0.45),
      roadPaint,
    );
  }

  @override
  bool shouldRepaint(_MapGridPainter oldDelegate) =>
      oldDelegate.isDark != isDark;
}
