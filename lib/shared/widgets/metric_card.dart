import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_typography.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/theme/app_theme.dart';

// ─── MetricCard ───────────────────────────────────────────────────────────────

/// A KPI card that displays a single labelled metric value with an optional
/// trend delta indicator, accent icon, and shimmer skeleton loading state.
///
/// **Usage:**
/// ```dart
/// MetricCard(
///   label: 'Active Workers',
///   value: '42',
///   delta: '+3 today',
///   isDeltaPositive: true,
///   icon: Icons.people_alt_rounded,
///   accentColor: AppColors.primary600,
/// )
/// ```
class MetricCard extends StatelessWidget {
  /// Short descriptive label shown above the value (auto-uppercased).
  final String label;

  /// The primary metric value to display (e.g. "42", "98.6%", "3h 20m").
  final String value;

  /// Optional delta / change string shown beneath the value (e.g. "+5 today").
  final String? delta;

  /// Whether the [delta] represents a positive trend. Controls the icon and
  /// text colour. Defaults to `true`.
  final bool isDeltaPositive;

  /// Accent colour applied to the icon badge and used as the leading visual
  /// cue. Falls back to [AppColors.primary600] when null.
  final Color? accentColor;

  /// Optional leading icon displayed in a tinted badge beside the label.
  final IconData? icon;

  /// Callback invoked when the card is tapped. Adds no visual tap feedback
  /// beyond the [GestureDetector]; wrap in [InkWell] at the call-site if you
  /// need a ripple effect.
  final VoidCallback? onTap;

  /// Optional widget rendered at the trailing end of the label row
  /// (e.g. a popup-menu button or a badge chip).
  final Widget? trailing;

  /// When `true`, renders an animated shimmer skeleton instead of real content.
  /// Useful while the underlying data is loading.
  final bool isLoading;

  const MetricCard({
    super.key,
    required this.label,
    required this.value,
    this.delta,
    this.isDeltaPositive = true,
    this.accentColor,
    this.icon,
    this.onTap,
    this.trailing,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = accentColor ?? AppColors.primary600;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: AppSpacing.cardPadding,
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : AppColors.white,
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          border: Border.all(
            color: isDark ? AppColors.darkBorder : AppColors.white.withValues(alpha: 0.5),
            width: 1.5,
          ),
          boxShadow: AppTheme.shadowMedium,
        ),
        child: isLoading
            ? const _SkeletonContent()
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Label row ──────────────────────────────────────
                  Row(
                    children: [
                      if (icon != null) ...[
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: accent.withValues(alpha: 0.10),
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusSm),
                          ),
                          child: Icon(icon, size: 16, color: accent),
                        ),
                        const SizedBox(width: AppSpacing.s2),
                      ],
                      Expanded(
                        child: Text(
                          label.toUpperCase(),
                          style: AppTypography.labelCaps(
                            color: isDark
                                ? AppColors.gray400
                                : AppColors.gray500,
                          ),
                        ),
                      ),
                      ?trailing,
                    ],
                  ),

                  const SizedBox(height: AppSpacing.s3),

                  // ── Primary value ──────────────────────────────────
                  Text(
                    value,
                    style: AppTypography.displayLg(
                      color: isDark ? AppColors.gray50 : AppColors.gray900,
                    ),
                  ),

                  // ── Delta row ──────────────────────────────────────
                  if (delta != null) ...[
                    const SizedBox(height: AppSpacing.s2),
                    Row(
                      children: [
                        Icon(
                          isDeltaPositive
                              ? Icons.trending_up_rounded
                              : Icons.trending_down_rounded,
                          size: 14,
                          color: isDeltaPositive
                              ? AppColors.success500
                              : AppColors.danger500,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          delta!,
                          style: AppTypography.caption(
                            color: isDeltaPositive
                                ? AppColors.success500
                                : AppColors.danger500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
      ),
    );
  }
}

// ─── Skeleton / Shimmer ──────────────────────────────────────────────────────

/// Internal skeleton placeholder rendered when [MetricCard.isLoading] is true.
///
/// Animates a pulsing gradient sweep across three placeholder blocks that
/// mirror the label / value / delta layout of a real card.
class _SkeletonContent extends StatefulWidget {
  const _SkeletonContent();

  @override
  State<_SkeletonContent> createState() => _SkeletonContentState();
}

class _SkeletonContentState extends State<_SkeletonContent>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _shimmerOffset;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();

    // Drive the gradient highlight position from -1 → 2 so it sweeps fully
    // across the widget from left to right on each cycle.
    _shimmerOffset = Tween<double>(begin: -1.5, end: 2.5).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnimatedBuilder(
      animation: _shimmerOffset,
      builder: (context, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _ShimmerBox(
              width: 64,
              height: 12,
              offset: _shimmerOffset.value,
              isDark: isDark,
            ),
            const SizedBox(height: 12),
            _ShimmerBox(
              width: 120,
              height: 34,
              offset: _shimmerOffset.value,
              isDark: isDark,
            ),
            const SizedBox(height: 8),
            _ShimmerBox(
              width: 72,
              height: 12,
              offset: _shimmerOffset.value,
              isDark: isDark,
            ),
          ],
        );
      },
    );
  }
}

/// A single shimmer rectangle used inside [_SkeletonContent].
class _ShimmerBox extends StatelessWidget {
  final double width;
  final double height;
  final double offset;
  final bool isDark;

  const _ShimmerBox({
    required this.width,
    required this.height,
    required this.offset,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    // Base and highlight colours adapt to the current theme brightness.
    final base =
        isDark ? AppColors.darkBorder : AppColors.gray200;
    final highlight =
        isDark ? AppColors.darkBorderStrong : AppColors.gray100;

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        gradient: LinearGradient(
          begin: Alignment(offset - 1, 0),
          end: Alignment(offset + 1, 0),
          colors: [base, highlight, base],
          stops: const [0.0, 0.5, 1.0],
        ),
      ),
    );
  }
}

// ─── DualMetricCard ───────────────────────────────────────────────────────────

/// A card showing two related stats side-by-side, separated by a vertical
/// divider.  Useful for pairing complementary metrics such as
/// "Checked In / Checked Out" or "On Route / Idle".
///
/// **Usage:**
/// ```dart
/// DualMetricCard(
///   leftLabel: 'Checked In',
///   leftValue: '38',
///   leftColor: AppColors.success500,
///   rightLabel: 'Absent',
///   rightValue: '4',
///   rightColor: AppColors.danger500,
/// )
/// ```
class DualMetricCard extends StatelessWidget {
  /// Label for the left metric (auto-uppercased).
  final String leftLabel;

  /// Value string for the left metric.
  final String leftValue;

  /// Colour applied to the left metric value text.
  final Color leftColor;

  /// Label for the right metric (auto-uppercased).
  final String rightLabel;

  /// Value string for the right metric.
  final String rightValue;

  /// Colour applied to the right metric value text.
  final Color rightColor;

  const DualMetricCard({
    super.key,
    required this.leftLabel,
    required this.leftValue,
    required this.leftColor,
    required this.rightLabel,
    required this.rightValue,
    required this.rightColor,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: AppSpacing.cardPadding,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.white,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.white.withValues(alpha: 0.5),
          width: 1.5,
        ),
        boxShadow: AppTheme.shadowMedium,
      ),
      child: Row(
        children: [
          // ── Left stat ─────────────────────────────────────────────
          Expanded(
            child: _StatBlock(
              label: leftLabel,
              value: leftValue,
              color: leftColor,
            ),
          ),

          // ── Divider ───────────────────────────────────────────────
          Container(
            width: 1,
            height: 48,
            color: isDark ? AppColors.darkBorder : AppColors.gray200,
            margin: const EdgeInsets.symmetric(horizontal: AppSpacing.s4),
          ),

          // ── Right stat ────────────────────────────────────────────
          Expanded(
            child: _StatBlock(
              label: rightLabel,
              value: rightValue,
              color: rightColor,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── _StatBlock ───────────────────────────────────────────────────────────────

/// Internal label + value column used inside [DualMetricCard].
class _StatBlock extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatBlock({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: AppTypography.labelCaps(
            color: isDark ? AppColors.gray400 : AppColors.gray500,
          ),
        ),
        const SizedBox(height: AppSpacing.s2),
        Text(
          value,
          style: AppTypography.headingXl(color: color),
        ),
      ],
    );
  }
}
