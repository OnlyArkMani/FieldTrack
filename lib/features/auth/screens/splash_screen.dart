import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/router/app_router.dart';
import '../providers/auth_provider.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.92, end: 1.08).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Light, premium green/yellow aesthetic
    final bgColor = AppColors.gray50;
    final brandColor = AppColors.primary600;
    final accentColor = AppColors.amber500;

    return Scaffold(
      backgroundColor: bgColor,
      body: Stack(
        children: [
          // Subtle warm radial glow behind logo
          Positioned.fill(
            child: Center(
              child: Container(
                width: 280,
                height: 280,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      accentColor.withValues(alpha: 0.12),
                      accentColor.withValues(alpha: 0.0),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Main content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Animated logo container
                AnimatedBuilder(
                  animation: _pulseAnimation,
                  builder: (context, child) => Transform.scale(
                    scale: _pulseAnimation.value,
                    child: child,
                  ),
                  child: Container(
                    width: 88,
                    height: 88,
                    decoration: BoxDecoration(
                      color: brandColor,
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: [
                        BoxShadow(
                          color: brandColor.withValues(alpha: 0.35),
                          blurRadius: 28,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.location_on_rounded,
                      size: 44,
                      color: Colors.white,
                    ),
                  ),
                )
                    .animate()
                    .scale(
                      begin: const Offset(0.5, 0.5),
                      end: const Offset(1.0, 1.0),
                      duration: 700.ms,
                      curve: Curves.elasticOut,
                    )
                    .fadeIn(duration: 400.ms),

                const SizedBox(height: AppSpacing.s6),

                // App name
                Text(
                  'FieldTrack',
                  style: AppTypography.display(
                    color: const Color(0xFF1A1A2E),
                  ).copyWith(
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                )
                    .animate(delay: 250.ms)
                    .fadeIn(duration: 500.ms)
                    .slideY(begin: 0.25, end: 0, curve: Curves.easeOut),

                const SizedBox(height: AppSpacing.s2),

                Text(
                  'Workforce Operations',
                  style: AppTypography.body(
                    color: const Color(0xFF78716C),
                  ).copyWith(letterSpacing: 0.3),
                )
                    .animate(delay: 400.ms)
                    .fadeIn(duration: 500.ms),

                const SizedBox(height: 56),

                // Minimal dot loader
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(3, (i) {
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: brandColor.withValues(alpha: 0.4),
                        shape: BoxShape.circle,
                      ),
                    )
                        .animate(
                          delay: Duration(milliseconds: 800 + i * 150),
                          onPlay: (c) => c.repeat(reverse: true),
                        )
                        .fadeIn(duration: 400.ms)
                        .then()
                        .custom(
                          duration: 600.ms,
                          builder: (_, value, child) => Transform.scale(
                            scale: 0.7 + 0.6 * value,
                            child: child,
                          ),
                        );
                  }),
                ),
              ],
            ),
          ),

          // Version tag bottom-center
          Positioned(
            bottom: 32,
            left: 0,
            right: 0,
            child: Text(
              'v1.0',
              textAlign: TextAlign.center,
              style: AppTypography.caption(
                color: const Color(0xFFA8A29E),
              ),
            )
                .animate(delay: 1000.ms)
                .fadeIn(duration: 600.ms),
          ),
        ],
      ),
    );
  }
}
