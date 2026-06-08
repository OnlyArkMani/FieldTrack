import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/models/mock_data.dart';
import '../../../shared/models/employee_model.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../tracking/presentation/providers/tracking_provider.dart';

class EmployeeHistoryScreen extends ConsumerWidget {
  const EmployeeHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final routeState = ref.watch(dailyRouteProvider((employeeId: '00000000-0000-0000-0000-000000000001', date: null)));

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.gray50,
      appBar: AppBar(
        title: const Text('Route History'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.calendar_today_rounded, size: 20),
            tooltip: 'Pick date',
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          // ── Date header ───────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.s4),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkSurface : AppColors.white,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  border: Border.all(
                    color:
                        isDark ? AppColors.darkBorder : AppColors.gray200,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.today_rounded,
                      size: 18,
                      color: AppColors.primary600,
                    ),
                    const SizedBox(width: AppSpacing.s2),
                    Text(
                      'Today — June 3, 2026',
                      style: AppTypography.bodyMedium(
                        color: isDark ? AppColors.gray100 : AppColors.gray900,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '8.4 km total',
                      style: AppTypography.bodySm(
                        color: isDark ? AppColors.gray400 : AppColors.gray500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ── Summary strip ─────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.s4,
                0,
                AppSpacing.s4,
                AppSpacing.s4,
              ),
              child: Wrap(
                spacing: AppSpacing.s2,
                runSpacing: AppSpacing.s2,
                children: [
                  _SummaryChip(
                    icon: Icons.timer_rounded,
                    label: '6h 24m',
                    color: AppColors.primary600,
                    isDark: isDark,
                  ),
                  _SummaryChip(
                    icon: Icons.location_on_rounded,
                    label: '4 sites',
                    color: AppColors.success500,
                    isDark: isDark,
                  ),
                  _SummaryChip(
                    icon: Icons.route_rounded,
                    label: '8.4 km',
                    color: AppColors.teal500,
                    isDark: isDark,
                  ),
                ],
              ),
            ),
          ),

          // ── Timeline ──────────────────────────────────────────
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final event = RouteEventModel(time: routeState.value?.locations[index].recordedAt ?? "", event: "Location Update", location: "${routeState.value?.locations[index].latitude}, ${routeState.value?.locations[index].longitude}", type: RouteEventType.siteArrival);
                  final isLast =
                      index == (routeState.value?.locations.length ?? 0) - 1;
                  return _TimelineRow(
                    event: event,
                    isLast: isLast,
                    isDark: isDark,
                  )
                      .animate(
                        delay: Duration(milliseconds: index * 80),
                      )
                      .fadeIn(duration: 300.ms)
                      .slideX(begin: -0.1, end: 0);
                },
                childCount: (routeState.value?.locations.length ?? 0),
              ),
            ),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: AppSpacing.s8),
          ),
        ],
      ),
    );
  }
}

// ── Summary Chip ───────────────────────────────────────────────────────────

class _SummaryChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final bool isDark;

  const _SummaryChip({
    required this.icon,
    required this.label,
    required this.color,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final routeState = ref.watch(dailyRouteProvider((employeeId: '00000000-0000-0000-0000-000000000001', date: null)));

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

// ── Timeline Row ───────────────────────────────────────────────────────────

class _TimelineRow extends StatelessWidget {
  final RouteEventModel event;
  final bool isLast;
  final bool isDark;

  const _TimelineRow({
    required this.event,
    required this.isLast,
    required this.isDark,
  });

  Color get _dotColor {
    switch (event.type) {
      case RouteEventType.checkIn:
        return AppColors.success500;
      case RouteEventType.checkOut:
        return AppColors.danger500;
      case RouteEventType.siteArrival:
        return AppColors.primary600;
      case RouteEventType.siteDeparture:
        return AppColors.gray400;
      case RouteEventType.breakStart:
        return AppColors.amber500;
      case RouteEventType.breakEnd:
        return AppColors.amber500;
      case RouteEventType.breach:
        return AppColors.dangerRose;
    }
  }

  IconData get _icon {
    switch (event.type) {
      case RouteEventType.checkIn:
        return Icons.login_rounded;
      case RouteEventType.checkOut:
        return Icons.logout_rounded;
      case RouteEventType.siteArrival:
        return Icons.location_on_rounded;
      case RouteEventType.siteDeparture:
        return Icons.location_off_rounded;
      case RouteEventType.breakStart:
        return Icons.coffee_rounded;
      case RouteEventType.breakEnd:
        return Icons.play_arrow_rounded;
      case RouteEventType.breach:
        return Icons.shield_rounded;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final routeState = ref.watch(dailyRouteProvider((employeeId: '00000000-0000-0000-0000-000000000001', date: null)));

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Time label column ────────────────────────────────
          SizedBox(
            width: 58,
            child: Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                event.time,
                style: AppTypography.caption(
                  color: isDark ? AppColors.gray400 : AppColors.gray500,
                ),
                textAlign: TextAlign.right,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.s3),

          // ── Dot + connector line ─────────────────────────────
          Column(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: _dotColor.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                  border: Border.all(color: _dotColor, width: 2),
                ),
                child: Icon(_icon, size: 14, color: _dotColor),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    decoration: BoxDecoration(
                      color: isDark
                          ? AppColors.darkBorder
                          : AppColors.gray200,
                      borderRadius: BorderRadius.circular(1),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: AppSpacing.s3),

          // ── Event content card ───────────────────────────────
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.s4),
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.s3),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkSurface : AppColors.white,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  border: Border.all(
                    color:
                        isDark ? AppColors.darkBorder : AppColors.gray200,
                  ),
                  boxShadow: AppTheme.shadowLow,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event.event,
                      style: AppTypography.bodyMedium(
                        color: isDark
                            ? AppColors.gray100
                            : AppColors.gray900,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      event.location,
                      style: AppTypography.bodySm(
                        color: isDark
                            ? AppColors.gray400
                            : AppColors.gray600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
