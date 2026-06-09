import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/models/employee_model.dart';

import '../../../shared/widgets/app_avatar.dart';
import '../../../shared/widgets/status_chip.dart';
import '../presentation/providers/supervisor_provider.dart';

class ComplianceOverviewScreen extends ConsumerWidget {
  const ComplianceOverviewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final snap = (ref.watch(complianceSnapshotProvider).valueOrNull ?? const ComplianceSnapshot(totalTracked: 0, overallRate: 0, insideSite: 0, outsideSite: 0, gpsDisabled: 0, lowBattery: 0, noCheckIn: 0, violationsToday: 0, violationsThisWeek: 0, resolvedToday: 0));

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.darkBg : AppColors.gray50,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // ── App Bar ─────────────────────────────────────────────
            SliverToBoxAdapter(
              child: _ComplianceHeader(isDark: isDark, snap: snap),
            ),

            // ── KPI Grid ────────────────────────────────────────────
            SliverToBoxAdapter(
              child: _KpiGrid(snap: snap, isDark: isDark),
            ),

            // ── Violation Stats Row ──────────────────────────────────
            SliverToBoxAdapter(
              child: _ViolationStatsRow(snap: snap, isDark: isDark),
            ),

            // ── Weekly Trend Chart ───────────────────────────────────
            SliverToBoxAdapter(
              child: _WeeklyTrendChart(isDark: isDark),
            ),

            // ── Employee Status ──────────────────────────────────────
            SliverToBoxAdapter(
              child: _EmployeeStatusSection(isDark: isDark),
            ),

            // ── Recent Violations ────────────────────────────────────
            SliverToBoxAdapter(
              child: _RecentViolationsSection(isDark: isDark, context: context),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.s8),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Header with title + compliance ring
// ─────────────────────────────────────────────────────────────────────────────

class _ComplianceHeader extends ConsumerWidget {
  final bool isDark;
  final ComplianceSnapshot snap;

  const _ComplianceHeader({required this.isDark, required this.snap});

  Color get _ringColor {
    if (snap.overallRate >= 85) return AppColors.success500;
    if (snap.overallRate >= 70) return AppColors.amber500;
    return AppColors.danger500;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s4, AppSpacing.s5, AppSpacing.s4, AppSpacing.s4,
      ),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.white,
        border: Border(
          bottom: BorderSide(
            color: isDark ? AppColors.darkBorder : AppColors.gray200,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title row
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Compliance Monitor',
                      style: AppTypography.display(
                        color: isDark ? AppColors.gray50 : AppColors.gray900,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s1),
                    Text(
                      'Live team compliance status',
                      style: AppTypography.body(
                        color: isDark ? AppColors.gray400 : AppColors.gray500,
                      ),
                    ),
                  ],
                ),
              ),
              // Compliance ring
              SizedBox(
                width: 160,
                height: 160,
                child: CustomPaint(
                  painter: _ComplianceRingPainter(
                    rate: snap.overallRate,
                    ringColor: _ringColor,
                    trackColor: isDark
                        ? AppColors.darkElevated
                        : AppColors.gray100,
                  ),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${snap.overallRate.toStringAsFixed(1)}%',
                          style: AppTypography.displayLg(
                            color: _ringColor,
                          ),
                        ),
                        Text(
                          'overall',
                          style: AppTypography.caption(
                            color: isDark
                                ? AppColors.gray400
                                : AppColors.gray500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
                  .animate()
                  .scaleXY(begin: 0.7, end: 1.0, duration: 600.ms,
                      curve: Curves.elasticOut),
            ],
          ),
        ],
      ),
    );
  }
}

class _ComplianceRingPainter extends CustomPainter {
  final double rate;
  final Color ringColor;
  final Color trackColor;

  _ComplianceRingPainter({
    required this.rate,
    required this.ringColor,
    required this.trackColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.shortestSide / 2) - 14;
    const strokeWidth = 14.0;

    // Track arc (full circle)
    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, trackPaint);

    // Value arc
    final valuePaint = Paint()
      ..color = ringColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final sweepAngle = 2 * math.pi * (rate / 100);

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,   // start at top
      sweepAngle,
      false,
      valuePaint,
    );

    // Glow effect
    final glowPaint = Paint()
      ..color = ringColor.withValues(alpha: 0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth + 8
      ..strokeCap = StrokeCap.round
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      sweepAngle,
      false,
      glowPaint,
    );
  }

  @override
  bool shouldRepaint(_ComplianceRingPainter old) =>
      old.rate != rate || old.ringColor != ringColor;
}

// ─────────────────────────────────────────────────────────────────────────────
// KPI 2×3 Grid
// ─────────────────────────────────────────────────────────────────────────────

class _KpiGrid extends ConsumerWidget {
  final ComplianceSnapshot snap;
  final bool isDark;

  const _KpiGrid({required this.snap, required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = [
      _KpiItem(
        icon: Icons.person_pin_circle_rounded,
        count: snap.insideSite,
        label: 'Inside Site',
        color: AppColors.success500,
      ),
      _KpiItem(
        icon: Icons.person_off_rounded,
        count: snap.outsideSite,
        label: 'Outside Site',
        color: AppColors.danger500,
      ),
      _KpiItem(
        icon: Icons.gps_off_rounded,
        count: snap.gpsDisabled,
        label: 'GPS Disabled',
        color: AppColors.violet500,
      ),
      _KpiItem(
        icon: Icons.battery_alert_rounded,
        count: snap.lowBattery,
        label: 'Low Battery',
        color: AppColors.amber500,
      ),
      _KpiItem(
        icon: Icons.alarm_off_rounded,
        count: snap.noCheckIn,
        label: 'No Check-In',
        color: AppColors.dangerRose,
      ),
      _KpiItem(
        icon: Icons.verified_rounded,
        count: snap.resolvedToday,
        label: 'Resolved Today',
        color: AppColors.teal500,
      ),
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s4, AppSpacing.s4, AppSpacing.s4, 0,
      ),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: AppSpacing.s3,
          crossAxisSpacing: AppSpacing.s3,
          childAspectRatio: 0.95,
        ),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return _KpiCard(item: item, isDark: isDark, index: index);
        },
      ),
    );
  }
}

class _KpiItem {
  final IconData icon;
  final int count;
  final String label;
  final Color color;

  const _KpiItem({
    required this.icon,
    required this.count,
    required this.label,
    required this.color,
  });
}

class _KpiCard extends ConsumerWidget {
  final _KpiItem item;
  final bool isDark;
  final int index;

  const _KpiCard({
    required this.item,
    required this.isDark,
    required this.index,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.white,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.gray200,
        ),
        boxShadow: AppTheme.shadowLow,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s3,
        vertical: AppSpacing.s3,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: item.color.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(
              item.icon,
              color: item.color,
              size: 20,
            ),
          ),
          const SizedBox(height: AppSpacing.s2),
          Text(
            '${item.count}',
            style: AppTypography.headingXl(
              color: isDark ? AppColors.gray50 : AppColors.gray900,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            item.label,
            style: AppTypography.caption(
              color: isDark ? AppColors.gray400 : AppColors.gray500,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    )
        .animate(delay: Duration(milliseconds: 60 * index))
        .fadeIn(duration: 350.ms)
        .slideY(begin: 0.15, end: 0, duration: 350.ms,
            curve: Curves.easeOut);
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Violation Stats Row
// ─────────────────────────────────────────────────────────────────────────────

class _ViolationStatsRow extends ConsumerWidget {
  final ComplianceSnapshot snap;
  final bool isDark;

  const _ViolationStatsRow({required this.snap, required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s4, AppSpacing.s4, AppSpacing.s4, 0,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : AppColors.white,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border: Border.all(
            color: isDark ? AppColors.darkBorder : AppColors.gray200,
          ),
          boxShadow: AppTheme.shadowLow,
        ),
        child: Row(
          children: [
            _StatCell(
              label: 'Today',
              value: '${snap.violationsToday} violations',
              color: AppColors.dangerRose,
              isDark: isDark,
            ),
            _Divider(isDark: isDark),
            _StatCell(
              label: 'This Week',
              value: '${snap.violationsThisWeek}',
              color: AppColors.amber500,
              isDark: isDark,
            ),
            _Divider(isDark: isDark),
            _StatCell(
              label: 'Resolved',
              value: '${snap.resolvedToday}',
              color: AppColors.teal500,
              isDark: isDark,
            ),
          ],
        ),
      ),
    )
        .animate()
        .fadeIn(delay: 200.ms, duration: 400.ms)
        .slideX(begin: -0.05, end: 0, duration: 400.ms);
  }
}

class _StatCell extends ConsumerWidget {
  final String label;
  final String value;
  final Color color;
  final bool isDark;

  const _StatCell({
    required this.label,
    required this.value,
    required this.color,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.s3,
          horizontal: AppSpacing.s3,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              label,
              style: AppTypography.caption(
                color: isDark ? AppColors.gray400 : AppColors.gray500,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: AppTypography.bodyMedium(color: color),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _Divider extends ConsumerWidget {
  final bool isDark;

  const _Divider({required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      width: 1,
      height: 40,
      color: isDark ? AppColors.darkBorder : AppColors.gray200,
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Weekly Compliance Trend Bar Chart
// ─────────────────────────────────────────────────────────────────────────────

class _WeeklyTrendChart extends ConsumerWidget {
  final bool isDark;

  const _WeeklyTrendChart({required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s4, AppSpacing.s4, AppSpacing.s4, 0,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : AppColors.white,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border: Border.all(
            color: isDark ? AppColors.darkBorder : AppColors.gray200,
          ),
          boxShadow: AppTheme.shadowLow,
        ),
        padding: const EdgeInsets.all(AppSpacing.s4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.bar_chart_rounded,
                  size: 20,
                  color: AppColors.primary600,
                ),
                const SizedBox(width: AppSpacing.s2),
                Text(
                  'Weekly Compliance Trend',
                  style: AppTypography.heading(
                    color: isDark ? AppColors.gray50 : AppColors.gray900,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.s4),
            SizedBox(
              height: 160,
              child: CustomPaint(
                painter: _TrendBarChartPainter(
                  data: <Map<String, dynamic>>[],
                  isDark: isDark,
                ),
                size: Size.infinite,
              ),
            ),
          ],
        ),
      ),
    )
        .animate()
        .fadeIn(delay: 300.ms, duration: 450.ms)
        .slideY(begin: 0.08, end: 0, duration: 400.ms);
  }
}

class _TrendBarChartPainter extends CustomPainter {
  final List<Map<String, dynamic>> data;
  final bool isDark;

  _TrendBarChartPainter({required this.data, required this.isDark});

  Color _barColor(double rate) {
    if (rate >= 85) return AppColors.success500;
    if (rate >= 70) return AppColors.amber500;
    return AppColors.danger500;
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;

    const labelAreaHeight = 36.0;
    const topPadding = 24.0; // space for % label above bar
    final chartHeight = size.height - labelAreaHeight - topPadding;
    final barWidth = (size.width / data.length) * 0.55;
    final gap = size.width / data.length;

    final labelTextStyle = TextStyle(
      fontFamily: 'monospace',
      fontSize: 10,
      fontWeight: FontWeight.w600,
      color: isDark ? AppColors.gray400 : AppColors.gray500,
    );

    final percentTextStyle = TextStyle(
      fontFamily: 'monospace',
      fontSize: 9,
      fontWeight: FontWeight.w700,
      color: isDark ? AppColors.gray300 : AppColors.gray700,
    );

    for (int i = 0; i < data.length; i++) {
      final entry = data[i];
      final rate = (entry['rate'] as num).toDouble();
      final day = entry['day'] as String;

      final barColor = _barColor(rate);
      final barHeight = (rate / 100) * chartHeight;
      final left = gap * i + (gap - barWidth) / 2;
      final top = topPadding + (chartHeight - barHeight);

      // Bar glow
      final glowPaint = Paint()
        ..color = barColor.withValues(alpha: 0.18)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(left - 2, top - 2, barWidth + 4, barHeight + 4),
          const Radius.circular(6),
        ),
        glowPaint,
      );

      // Bar fill
      final barPaint = Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            barColor,
            barColor.withValues(alpha: 0.65),
          ],
        ).createShader(Rect.fromLTWH(left, top, barWidth, barHeight));

      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(left, top, barWidth, barHeight),
          const Radius.circular(5),
        ),
        barPaint,
      );

      // % label above bar
      final percentSpan = TextSpan(
        text: '${rate.toStringAsFixed(0)}%',
        style: percentTextStyle,
      );
      final percentPainter = TextPainter(
        text: percentSpan,
        textDirection: TextDirection.ltr,
      )..layout();
      percentPainter.paint(
        canvas,
        Offset(
          left + barWidth / 2 - percentPainter.width / 2,
          top - percentPainter.height - 4,
        ),
      );

      // Day label
      final daySpan = TextSpan(text: day, style: labelTextStyle);
      final dayPainter = TextPainter(
        text: daySpan,
        textDirection: TextDirection.ltr,
      )..layout();
      dayPainter.paint(
        canvas,
        Offset(
          left + barWidth / 2 - dayPainter.width / 2,
          topPadding + chartHeight + 8,
        ),
      );
    }

    // Guideline at 85%
    final guideY = topPadding + chartHeight * (1 - 0.85);
    final guidePaint = Paint()
      ..color = AppColors.success500.withValues(alpha: 0.4)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    const dashWidth = 6.0;
    const dashSpace = 4.0;
    double x = 0;
    while (x < size.width) {
      canvas.drawLine(Offset(x, guideY), Offset(x + dashWidth, guideY),
          guidePaint);
      x += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(_TrendBarChartPainter old) => false;
}

// ─────────────────────────────────────────────────────────────────────────────
// Employee Status Section
// ─────────────────────────────────────────────────────────────────────────────

class _EmployeeStatusSection extends ConsumerWidget {
  final bool isDark;

  const _EmployeeStatusSection({required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s4, AppSpacing.s4, AppSpacing.s4, 0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.s3),
            child: Row(
              children: [
                Icon(
                  Icons.people_alt_rounded,
                  size: 20,
                  color: AppColors.primary600,
                ),
                const SizedBox(width: AppSpacing.s2),
                Text(
                  'Live Employee Status',
                  style: AppTypography.heading(
                    color: isDark ? AppColors.gray50 : AppColors.gray900,
                  ),
                ),
                const Spacer(),
                Text(
                  '${(ref.watch(teamMembersProvider('default-team')).valueOrNull ?? []).length} members',
                  style: AppTypography.caption(
                    color: isDark ? AppColors.gray400 : AppColors.gray500,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 130,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: (ref.watch(teamMembersProvider('default-team')).valueOrNull ?? []).length,
              separatorBuilder: (_, _) =>
                  const SizedBox(width: AppSpacing.s3),
              itemBuilder: (context, index) {
                final emp = (ref.watch(teamMembersProvider('default-team')).valueOrNull ?? [])[index];
                return _EmployeeMiniCard(
                  employee: emp,
                  isDark: isDark,
                  index: index,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _EmployeeMiniCard extends ConsumerWidget {
  final EmployeeModel employee;
  final bool isDark;
  final int index;

  const _EmployeeMiniCard({
    required this.employee,
    required this.isDark,
    required this.index,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      width: 100,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.white,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.gray200,
        ),
        boxShadow: AppTheme.shadowLow,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s2,
        vertical: AppSpacing.s3,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppAvatar(
            initials: employee.avatarInitials,
            color: employee.avatarColor,
            size: AppSpacing.avatarMd,
            status: employee.status,
            showStatusRing: true,
          ),
          const SizedBox(height: AppSpacing.s2),
          Text(
            employee.name.split(' ').first,
            style: AppTypography.bodySm(
              color: isDark ? AppColors.gray50 : AppColors.gray900,
            ).copyWith(fontWeight: FontWeight.w600),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.s1),
          StatusChip(
            status: employee.status,
            size: ChipSize.sm,
            showPulse: false,
          ),
        ],
      ),
    )
        .animate(delay: Duration(milliseconds: 50 * index))
        .fadeIn(duration: 300.ms)
        .slideX(begin: 0.1, end: 0, duration: 300.ms,
            curve: Curves.easeOut);
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Recent Violations Section
// ─────────────────────────────────────────────────────────────────────────────

class _RecentViolationsSection extends ConsumerWidget {
  final bool isDark;
  final BuildContext context;

  const _RecentViolationsSection({
    required this.isDark,
    required this.context,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final violations = <ViolationModel>[].take(4).toList();

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s4, AppSpacing.s4, AppSpacing.s4, 0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section header
          Row(
            children: [
              Icon(
                Icons.warning_amber_rounded,
                size: 20,
                color: AppColors.dangerRose,
              ),
              const SizedBox(width: AppSpacing.s2),
              Text(
                'Recent Violations',
                style: AppTypography.heading(
                  color: isDark ? AppColors.gray50 : AppColors.gray900,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  // Navigate to all violations list
                },
                child: Text(
                  'See All',
                  style: AppTypography.bodyMedium(
                    color: AppColors.primary600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s3),

          // Violation rows
          Container(
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkSurface : AppColors.white,
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              border: Border.all(
                color: isDark ? AppColors.darkBorder : AppColors.gray200,
              ),
              boxShadow: AppTheme.shadowLow,
            ),
            child: Column(
              children: violations.asMap().entries.map((entry) {
                final index = entry.key;
                final v = entry.value;
                final isLast = index == violations.length - 1;
                return Column(
                  children: [
                    _ViolationRow(
                      violation: v,
                      isDark: isDark,
                      onTap: () {
                        context.push('/supervisor/compliance/violations/${v.id}');
                      },
                      index: index,
                    ),
                    if (!isLast)
                      Divider(
                        height: 1,
                        thickness: 1,
                        color: isDark
                            ? AppColors.darkBorder
                            : AppColors.gray100,
                        indent: AppSpacing.s4,
                        endIndent: AppSpacing.s4,
                      ),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _ViolationRow extends ConsumerWidget {
  final ViolationModel violation;
  final bool isDark;
  final VoidCallback onTap;
  final int index;

  const _ViolationRow({
    required this.violation,
    required this.isDark,
    required this.onTap,
    required this.index,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s4,
          vertical: AppSpacing.s3,
        ),
        child: Row(
          children: [
            // Type color dot
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: violation.type.color,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: AppSpacing.s3),

            // Employee avatar
            AppAvatar(
              initials: violation.employeeInitials,
              color: violation.employeeColor,
              size: AppSpacing.avatarSm,
            ),
            const SizedBox(width: AppSpacing.s3),

            // Name & type
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    violation.employeeName,
                    style: AppTypography.bodyMedium(
                      color:
                          isDark ? AppColors.gray50 : AppColors.gray900,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    violation.type.label,
                    style: AppTypography.caption(
                        color: violation.type.color),
                  ),
                ],
              ),
            ),

            // Timestamp + badge
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  violation.timestamp,
                  style: AppTypography.caption(
                    color: isDark ? AppColors.gray400 : AppColors.gray500,
                  ),
                ),
                const SizedBox(height: 4),
                violation.isResolved
                    ? _Badge(
                        label: 'Resolved',
                        bg: AppColors.success50,
                        border: AppColors.success400,
                        text: AppColors.success700,
                      )
                    : _Badge(
                        label: 'Action Required',
                        bg: AppColors.danger50,
                        border: AppColors.danger400,
                        text: const Color(0xFF991B1B),
                      ),
              ],
            ),

            const SizedBox(width: AppSpacing.s2),
            Icon(
              Icons.chevron_right_rounded,
              size: 18,
              color: isDark ? AppColors.gray500 : AppColors.gray400,
            ),
          ],
        ),
      ),
    )
        .animate(delay: Duration(milliseconds: 80 * index + 400))
        .fadeIn(duration: 300.ms)
        .slideX(begin: 0.05, end: 0, duration: 300.ms);
  }
}

class _Badge extends ConsumerWidget {
  final String label;
  final Color bg;
  final Color border;
  final Color text;

  const _Badge({
    required this.label,
    required this.bg,
    required this.border,
    required this.text,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
        border: Border.all(color: border, width: 1),
      ),
      child: Text(
        label,
        style: AppTypography.caption(color: text).copyWith(
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
