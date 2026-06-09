import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_theme.dart';

class CheckInHeroCard extends ConsumerStatefulWidget {
  final bool isCheckedIn;
  final String checkInTime;
  final String assignedSite;
  final VoidCallback onCheckIn;
  final VoidCallback onCheckOut;

  const CheckInHeroCard({
    super.key,
    required this.isCheckedIn,
    required this.checkInTime,
    required this.assignedSite,
    required this.onCheckIn,
    required this.onCheckOut,
  });

  @override
  ConsumerState<CheckInHeroCard> createState() => _CheckInHeroCardState();
}

class _CheckInHeroCardState extends ConsumerState<CheckInHeroCard>
    with SingleTickerProviderStateMixin {
  final double _dragProgress = 0.0;
  final bool _isTriggered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (widget.isCheckedIn) {
      return _CheckedInCard(
        checkInTime: widget.checkInTime.isEmpty ? '09:01 AM' : widget.checkInTime,
        assignedSite: widget.assignedSite,
        onCheckOut: widget.onCheckOut,
        isDark: isDark,
      );
    }

    return _CheckedOutCard(
      assignedSite: widget.assignedSite,
      onCheckIn: widget.onCheckIn,
      isDark: isDark,
    );
  }
}

class _CheckedOutCard extends ConsumerStatefulWidget {
  final String assignedSite;
  final VoidCallback onCheckIn;
  final bool isDark;

  const _CheckedOutCard({
    required this.assignedSite,
    required this.onCheckIn,
    required this.isDark,
  });

  @override
  ConsumerState<_CheckedOutCard> createState() => _CheckedOutCardState();
}

class _CheckedOutCardState extends ConsumerState<_CheckedOutCard> {
  double _dragValue = 0.0;
  final double _trackWidth = 280.0;
  final double _thumbSize = 56.0;
  bool _completed = false;

  void _onDragUpdate(DragUpdateDetails details) {
    if (_completed) return;
    setState(() {
      _dragValue = (_dragValue + details.delta.dx).clamp(
        0,
        _trackWidth - _thumbSize,
      );
    });
  }

  void _onDragEnd(DragEndDetails details) {
    if (_completed) return;
    final threshold = (_trackWidth - _thumbSize) * 0.85;
    if (_dragValue >= threshold) {
      setState(() {
        _dragValue = _trackWidth - _thumbSize;
        _completed = true;
      });
      Future.delayed(const Duration(milliseconds: 400), widget.onCheckIn);
    } else {
      setState(() => _dragValue = 0.0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final progress = _dragValue / (_trackWidth - _thumbSize);

    return Container(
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.white.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.location_off_rounded,
                  color: AppColors.white,
                  size: 16,
                ),
              ),
              const SizedBox(width: AppSpacing.s2),
              Text(
                'Not Checked In',
                style: AppTypography.bodyMedium(color: AppColors.white),
              ),
              const Spacer(),
              Text(
                TimeOfDay.now().format(context),
                style: AppTypography.caption(
                  color: AppColors.white.withValues(alpha: 0.7),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s3),
          Text(
            widget.assignedSite,
            style: AppTypography.bodySm(
              color: AppColors.white.withValues(alpha: 0.8),
            ),
          ),
          const SizedBox(height: AppSpacing.s5),

          // Slide to Check In
          Container(
            width: double.infinity,
            height: 64,
            decoration: BoxDecoration(
              color: AppColors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Label fades as progress increases
                AnimatedOpacity(
                  opacity: 1 - progress,
                  duration: const Duration(milliseconds: 100),
                  child: Text(
                    'Slide to Check In  →',
                    style: AppTypography.bodyMedium(
                      color: AppColors.white.withValues(alpha: 0.8),
                    ),
                  ),
                ),

                // Success label
                AnimatedOpacity(
                  opacity: progress,
                  duration: const Duration(milliseconds: 100),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.check_circle_rounded,
                          color: AppColors.white, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'Checking In...',
                        style: AppTypography.bodyMedium(color: AppColors.white),
                      ),
                    ],
                  ),
                ),

                // Draggable thumb
                Positioned(
                  left: _dragValue + 4,
                  child: GestureDetector(
                    onHorizontalDragUpdate: _onDragUpdate,
                    onHorizontalDragEnd: _onDragEnd,
                    child: AnimatedContainer(
                      duration: _completed
                          ? const Duration(milliseconds: 200)
                          : Duration.zero,
                      width: _thumbSize,
                      height: _thumbSize,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.15),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Icon(
                        _completed
                            ? Icons.check_rounded
                            : Icons.chevron_right_rounded,
                        color: AppColors.primary600,
                        size: 24,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CheckedInCard extends StatelessWidget {
  final String checkInTime;
  final String assignedSite;
  final VoidCallback onCheckOut;
  final bool isDark;

  const _CheckedInCard({
    required this.checkInTime,
    required this.assignedSite,
    required this.onCheckOut,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s5),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF059669), Color(0xFF10B981)],
        ),
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        boxShadow: [
          BoxShadow(
            color: AppColors.success500.withValues(alpha: 0.30),
            offset: const Offset(0, 8),
            blurRadius: 32,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.white.withValues(alpha: 0.20),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.check_circle_rounded,
                  color: AppColors.white,
                  size: 16,
                ),
              ),
              const SizedBox(width: AppSpacing.s2),
              Text(
                'Checked In',
                style: AppTypography.bodyMedium(color: AppColors.white),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.white.withValues(alpha: 0.20),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: AppColors.white,
                        shape: BoxShape.circle,
                      ),
                    )
                        .animate(onPlay: (c) => c.repeat())
                        .fadeOut(duration: 800.ms)
                        .then()
                        .fadeIn(duration: 800.ms),
                    const SizedBox(width: 6),
                    Text(
                      'Live',
                      style: AppTypography.caption(color: AppColors.white),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s3),
          Text(
            checkInTime,
            style: AppTypography.displayLg(color: AppColors.white),
          ),
          const SizedBox(height: 2),
          Text(
            assignedSite,
            style: AppTypography.bodySm(
              color: AppColors.white.withValues(alpha: 0.8),
            ),
          ),
          const SizedBox(height: AppSpacing.s5),
          Row(
            children: [
              Expanded(
                child: _StatPill(
                  icon: Icons.timer_outlined,
                  label: '6h 12m',
                  description: 'Time Worked',
                ),
              ),
              const SizedBox(width: AppSpacing.s3),
              Expanded(
                child: _StatPill(
                  icon: Icons.route_rounded,
                  label: '8.4 km',
                  description: 'Distance',
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s3),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: onCheckOut,
              icon: const Icon(Icons.logout_rounded, size: 16, color: AppColors.white),
              label: Text(
                'Check Out',
                style: AppTypography.bodyMedium(color: AppColors.white),
              ),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: AppColors.white.withValues(alpha: 0.5)),
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final String description;

  const _StatPill({
    required this.icon,
    required this.label,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppColors.white.withValues(alpha: 0.8)),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTypography.bodyMedium(color: AppColors.white),
              ),
              Text(
                description,
                style: AppTypography.caption(
                  color: AppColors.white.withValues(alpha: 0.7),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
