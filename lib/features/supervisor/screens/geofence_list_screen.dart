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


class GeofenceListScreen extends ConsumerStatefulWidget {
  const GeofenceListScreen({super.key});

  @override
  ConsumerState<GeofenceListScreen> createState() => _GeofenceListScreenState();
}

class _GeofenceListScreenState extends ConsumerState<GeofenceListScreen>
    with SingleTickerProviderStateMixin {
  final _searchController = TextEditingController();
  String _query = '';
  GeofenceShape? _shapeFilter;
  bool _activeOnly = false;
  bool _breachesOnly = false;
  bool _isLoading = true;
  late final AnimationController _pulseCtrl;

  @override
  void initState() {
    super.initState();
    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

    Future.delayed(const Duration(milliseconds: 700), () {
      if (mounted) setState(() => _isLoading = false);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _pulseCtrl.dispose();
    super.dispose();
  }

  List<GeofenceModel> get _filtered {
    return (ref.watch(geofencesProvider).valueOrNull ?? []).where((g) {
      final matchesShape = _shapeFilter == null || g.shape == _shapeFilter;
      final matchesActive = !_activeOnly || g.isActive;
      final matchesBreaches = !_breachesOnly || g.violationsToday > 0;
      final q = _query.toLowerCase();
      final matchesQuery = _query.isEmpty ||
          g.name.toLowerCase().contains(q) ||
          g.siteName.toLowerCase().contains(q);
      return matchesShape && matchesActive && matchesBreaches && matchesQuery;
    }).toList();
  }

  double get _avgCompliance {
    final list = (ref.watch(geofencesProvider).valueOrNull ?? []);
    if (list.isEmpty) return 0;
    return list.fold(0.0, (s, g) => s + g.complianceRate) / list.length;
  }

  int get _totalViolationsToday =>
      (ref.watch(geofencesProvider).valueOrNull ?? []).fold(0, (s, g) => s + g.violationsToday);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final filtered = _filtered;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.gray50,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // ── Header ──────────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                    AppSpacing.s4, AppSpacing.s4, AppSpacing.s4, 0),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Geofences',
                            style: AppTypography.display(
                                color: isDark
                                    ? AppColors.gray50
                                    : AppColors.gray900),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${(ref.watch(geofencesProvider).valueOrNull ?? []).length} zones • ${(ref.watch(geofencesProvider).valueOrNull ?? []).where((g) => g.isActive).length} active',
                            style: AppTypography.body(
                                color: isDark
                                    ? AppColors.gray400
                                    : AppColors.gray500),
                          ),
                        ],
                      ),
                    ),
                    FilledButton.icon(
                      onPressed: () =>
                          context.push('/supervisor/geofences/create'),
                      icon: const Icon(Icons.add_rounded, size: 18),
                      label: const Text('New Zone'),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.primary600,
                        foregroundColor: AppColors.white,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusFull),
                        ),
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 350.ms).slideY(begin: -0.08, end: 0),
            ),

            // ── KPI Strip ──────────────────────────────────────────────
            SliverToBoxAdapter(
              child: SizedBox(
                height: 96,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.fromLTRB(
                      AppSpacing.s4, AppSpacing.s3, AppSpacing.s4, 0),
                  children: [
                    _KpiTile(
                      label: 'Total Zones',
                      value: '${(ref.watch(geofencesProvider).valueOrNull ?? []).length}',
                      color: AppColors.primary600,
                      icon: Icons.fence_rounded,
                      isDark: isDark,
                    ),
                    _KpiTile(
                      label: 'Active',
                      value:
                          '${(ref.watch(geofencesProvider).valueOrNull ?? []).where((g) => g.isActive).length}',
                      color: AppColors.success500,
                      icon: Icons.gps_fixed_rounded,
                      isDark: isDark,
                    ),
                    _KpiTile(
                      label: 'Breaches Today',
                      value: '$_totalViolationsToday',
                      color: AppColors.dangerRose,
                      icon: Icons.shield_rounded,
                      isDark: isDark,
                      highlight: _totalViolationsToday > 0,
                    ),
                    _KpiTile(
                      label: 'Avg Compliance',
                      value: '${_avgCompliance.toStringAsFixed(0)}%',
                      color: _avgCompliance >= 85
                          ? AppColors.success500
                          : _avgCompliance >= 70
                              ? AppColors.amber500
                              : AppColors.dangerRose,
                      icon: Icons.verified_rounded,
                      isDark: isDark,
                    ),
                    _KpiTile(
                      label: 'Total Assigned',
                      value:
                          '${(ref.watch(geofencesProvider).valueOrNull ?? []).fold(0, (s, g) => s + g.assignedEmployeeIds.length)}',
                      color: AppColors.teal500,
                      icon: Icons.people_rounded,
                      isDark: isDark,
                    ),
                  ],
                ),
              ).animate(delay: 60.ms).fadeIn(duration: 300.ms),
            ),

            // ── Search ─────────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(AppSpacing.s4,
                    AppSpacing.s4, AppSpacing.s4, AppSpacing.s2),
                child: TextField(
                  controller: _searchController,
                  onChanged: (v) => setState(() => _query = v),
                  style: AppTypography.body(
                      color: isDark ? AppColors.gray50 : AppColors.gray900),
                  decoration: InputDecoration(
                    hintText: 'Search geofences or sites…',
                    prefixIcon: Icon(Icons.search_rounded,
                        size: 20,
                        color: isDark
                            ? AppColors.gray400
                            : AppColors.gray500),
                    suffixIcon: _query.isNotEmpty
                        ? IconButton(
                            icon: Icon(Icons.clear_rounded,
                                size: 16,
                                color: isDark
                                    ? AppColors.gray400
                                    : AppColors.gray500),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _query = '');
                            },
                          )
                        : null,
                  ),
                ),
              ).animate(delay: 80.ms).fadeIn(duration: 300.ms),
            ),

            // ── Filter Chips ───────────────────────────────────────────
            SliverToBoxAdapter(
              child: SizedBox(
                height: 44,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.s4),
                  children: [
                    _FilterChip(
                      label: 'All',
                      isSelected: _shapeFilter == null &&
                          !_activeOnly &&
                          !_breachesOnly,
                      isDark: isDark,
                      onTap: () => setState(() {
                        _shapeFilter = null;
                        _activeOnly = false;
                        _breachesOnly = false;
                      }),
                    ),
                    _FilterChip(
                      label: 'Circle',
                      icon: Icons.circle_outlined,
                      isSelected: _shapeFilter == GeofenceShape.circle,
                      isDark: isDark,
                      onTap: () => setState(() => _shapeFilter =
                          _shapeFilter == GeofenceShape.circle
                              ? null
                              : GeofenceShape.circle),
                    ),
                    _FilterChip(
                      label: 'Polygon',
                      icon: Icons.pentagon_outlined,
                      isSelected: _shapeFilter == GeofenceShape.polygon,
                      isDark: isDark,
                      onTap: () => setState(() => _shapeFilter =
                          _shapeFilter == GeofenceShape.polygon
                              ? null
                              : GeofenceShape.polygon),
                    ),
                    _FilterChip(
                      label: 'Active',
                      icon: Icons.check_circle_rounded,
                      isSelected: _activeOnly,
                      isDark: isDark,
                      color: AppColors.success500,
                      onTap: () =>
                          setState(() => _activeOnly = !_activeOnly),
                    ),
                    _FilterChip(
                      label: 'Has Breaches',
                      icon: Icons.warning_rounded,
                      isSelected: _breachesOnly,
                      isDark: isDark,
                      color: AppColors.dangerRose,
                      onTap: () => setState(
                          () => _breachesOnly = !_breachesOnly),
                    ),
                  ],
                ),
              ).animate(delay: 100.ms).fadeIn(duration: 300.ms),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.s3)),

            // ── Results count ──────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.s4),
                child: Row(
                  children: [
                    Text(
                      _isLoading
                          ? 'Loading zones…'
                          : '${filtered.length} zone${filtered.length == 1 ? '' : 's'} found',
                      style: AppTypography.caption(
                          color: isDark
                              ? AppColors.gray400
                              : AppColors.gray500),
                    ),
                    if (_totalViolationsToday > 0) ...[
                      const SizedBox(width: AppSpacing.s2),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.dangerRose
                              .withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(
                              AppSpacing.radiusFull),
                        ),
                        child: Text(
                          '$_totalViolationsToday breach${_totalViolationsToday > 1 ? 'es' : ''} today',
                          style: AppTypography.caption(
                              color: AppColors.dangerRose),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.s2)),

            // ── Loading Skeletons ──────────────────────────────────────
            if (_isLoading)
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, i) => Padding(
                    padding: const EdgeInsets.fromLTRB(
                        AppSpacing.s4, 0, AppSpacing.s4, AppSpacing.s3),
                    child: _GeofenceCardSkeleton(isDark: isDark)
                        .animate(
                            delay: Duration(milliseconds: i * 80))
                        .fadeIn(duration: 300.ms),
                  ),
                  childCount: 3,
                ),
              )

            // ── Empty State ────────────────────────────────────────────
            else if (filtered.isEmpty)
              SliverFillRemaining(
                child: _EmptyState(
                  isDark: isDark,
                  hasQuery: _query.isNotEmpty || _activeOnly || _breachesOnly || _shapeFilter != null,
                ),
              )

            // ── Geofence Cards ─────────────────────────────────────────
            else
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, i) {
                    final geo = filtered[i];
                    return Padding(
                      padding: const EdgeInsets.fromLTRB(AppSpacing.s4,
                          0, AppSpacing.s4, AppSpacing.s3),
                      child: _GeofenceCard(
                        geofence: geo,
                        isDark: isDark,
                        pulseAnimation: _pulseCtrl,
                        onTap: () => context.push(
                            '/supervisor/geofences/${geo.id}/analytics'),
                        onEdit: () => context.push(
                            '/supervisor/geofences/${geo.id}/edit'),
                        onDelete: () =>
                            _showDeleteDialog(context, geo),
                      )
                          .animate(
                              delay: Duration(milliseconds: i * 60))
                          .fadeIn(duration: 320.ms)
                          .slideY(begin: 0.06, end: 0),
                    );
                  },
                  childCount: filtered.length,
                ),
              ),

            const SliverToBoxAdapter(
                child: SizedBox(height: AppSpacing.s16)),
          ],
        ),
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, GeofenceModel geo) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor:
            isDark ? AppColors.darkSurface : AppColors.white,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.dangerRose.withValues(alpha: 0.12),
                borderRadius:
                    BorderRadius.circular(AppSpacing.radiusSm),
              ),
              child: const Icon(Icons.delete_outline_rounded,
                  size: 20, color: AppColors.dangerRose),
            ),
            const SizedBox(width: AppSpacing.s3),
            Text('Delete Geofence',
                style: AppTypography.heading(
                    color: isDark
                        ? AppColors.gray50
                        : AppColors.gray900)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Are you sure you want to delete:',
              style: AppTypography.body(
                  color:
                      isDark ? AppColors.gray300 : AppColors.gray600),
            ),
            const SizedBox(height: AppSpacing.s2),
            Container(
              padding: AppSpacing.cardPaddingCompact,
              decoration: BoxDecoration(
                color: isDark
                    ? AppColors.darkElevated
                    : AppColors.gray50,
                borderRadius:
                    BorderRadius.circular(AppSpacing.radiusSm),
                border: Border.all(
                    color: isDark
                        ? AppColors.darkBorder
                        : AppColors.gray200),
              ),
              child: Row(
                children: [
                  Container(
                    width: 8,
                    height: 32,
                    decoration: BoxDecoration(
                      color: geo.color,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s3),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(geo.name,
                            style: AppTypography.bodyMedium(
                                color: isDark
                                    ? AppColors.gray100
                                    : AppColors.gray900),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis),
                        Text(geo.siteName,
                            style: AppTypography.caption(
                                color: isDark
                                    ? AppColors.gray400
                                    : AppColors.gray500),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.s3),
            Text(
              'This will permanently remove the zone and all associated monitoring rules. This cannot be undone.',
              style: AppTypography.bodySm(
                  color:
                      isDark ? AppColors.gray400 : AppColors.gray500),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Cancel',
                style: AppTypography.bodyMedium(
                    color: isDark
                        ? AppColors.gray400
                        : AppColors.gray600)),
          ),
          FilledButton.icon(
            onPressed: () => Navigator.pop(ctx),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.dangerRose,
              foregroundColor: AppColors.white,
              shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(AppSpacing.radiusFull)),
            ),
            icon: const Icon(Icons.delete_outline_rounded, size: 16),
            label: const Text('Delete Zone'),
          ),
        ],
      ),
    );
  }
}

// ─── Geofence Card ────────────────────────────────────────────────────────────

class _GeofenceCard extends ConsumerWidget {
  final GeofenceModel geofence;
  final bool isDark;
  final Animation<double> pulseAnimation;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _GeofenceCard({
    required this.geofence,
    required this.isDark,
    required this.pulseAnimation,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  Color get _complianceColor {
    if (geofence.complianceRate >= 85) return AppColors.success500;
    if (geofence.complianceRate >= 70) return AppColors.amber500;
    return AppColors.dangerRose;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasBreach = geofence.violationsToday > 0;
    final assignedEmployees = (ref.watch(teamMembersProvider('default-team')).valueOrNull ?? [])
        .where((e) => geofence.assignedEmployeeIds.contains(e.id))
        .toList();

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : AppColors.white,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(
            color: hasBreach
                ? AppColors.dangerRose.withValues(alpha: 0.40)
                : (isDark ? AppColors.darkBorder : AppColors.gray200),
            width: hasBreach ? 1.5 : 1,
          ),
          boxShadow: hasBreach
              ? [
                  BoxShadow(
                    color: AppColors.dangerRose.withValues(alpha: 0.08),
                    blurRadius: 12,
                    spreadRadius: 1,
                  ),
                  ...AppTheme.shadowLow,
                ]
              : AppTheme.shadowLow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Map Preview ──────────────────────────────────────
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(AppSpacing.radiusLg),
                topRight: Radius.circular(AppSpacing.radiusLg),
              ),
              child: SizedBox(
                height: 130,
                width: double.infinity,
                child: _MockMapPreview(
                  geofence: geofence,
                  isDark: isDark,
                  pulseAnimation: pulseAnimation,
                ),
              ),
            ),

            // ── Body ─────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.all(AppSpacing.s4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name + active badge
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              geofence.name,
                              style: AppTypography.heading(
                                  color: isDark
                                      ? AppColors.gray50
                                      : AppColors.gray900),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 3),
                            // Site association
                            Row(
                              children: [
                                Icon(Icons.business_rounded,
                                    size: 12,
                                    color: isDark
                                        ? AppColors.gray400
                                        : AppColors.gray500),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    geofence.siteName,
                                    style: AppTypography.caption(
                                        color: isDark
                                            ? AppColors.gray400
                                            : AppColors.gray500),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSpacing.s2),
                      _ActiveBadge(
                          isActive: geofence.isActive,
                          pulseAnimation: pulseAnimation),
                    ],
                  ),

                  const SizedBox(height: AppSpacing.s3),

                  // Shape + radius + employee count chips
                  Wrap(
                    spacing: AppSpacing.s2,
                    runSpacing: AppSpacing.s1,
                    children: [
                      _InfoChip(
                        icon: geofence.shape == GeofenceShape.circle
                            ? Icons.circle_outlined
                            : Icons.pentagon_outlined,
                        label: geofence.shape == GeofenceShape.circle
                            ? 'Circle'
                            : 'Polygon',
                        isDark: isDark,
                      ),
                      _InfoChip(
                        icon: Icons.straighten_rounded,
                        label: '${geofence.radiusMeters.toInt()} m',
                        isDark: isDark,
                      ),
                      _InfoChip(
                        icon: Icons.people_rounded,
                        label:
                            '${geofence.assignedEmployeeIds.length} assigned',
                        isDark: isDark,
                      ),
                      if (geofence.violationsThisWeek > 0)
                        _InfoChip(
                          icon: Icons.warning_amber_rounded,
                          label:
                              '${geofence.violationsThisWeek} this week',
                          isDark: isDark,
                          color: AppColors.amber500,
                        ),
                    ],
                  ),

                  const SizedBox(height: AppSpacing.s3),

                  // Compliance bar
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Compliance Rate',
                            style: AppTypography.caption(
                                color: isDark
                                    ? AppColors.gray400
                                    : AppColors.gray500),
                          ),
                          Row(
                            children: [
                              Text(
                                '${geofence.complianceRate.toStringAsFixed(0)}%',
                                style: AppTypography.caption(
                                        color: _complianceColor)
                                    .copyWith(fontWeight: FontWeight.w700),
                              ),
                              const SizedBox(width: 4),
                              Icon(
                                geofence.complianceRate >= 85
                                    ? Icons.check_circle_rounded
                                    : geofence.complianceRate >= 70
                                        ? Icons.warning_rounded
                                        : Icons.error_rounded,
                                size: 12,
                                color: _complianceColor,
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(
                            AppSpacing.radiusFull),
                        child: LinearProgressIndicator(
                          value: geofence.complianceRate / 100,
                          minHeight: 6,
                          backgroundColor: isDark
                              ? AppColors.darkElevated
                              : AppColors.gray100,
                          valueColor: AlwaysStoppedAnimation(
                              _complianceColor),
                        ),
                      ),
                    ],
                  ),

                  // Assigned employees row
                  if (assignedEmployees.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.s3),
                    _AssignedEmployeesRow(
                      employees: assignedEmployees,
                      totalCount: geofence.assignedEmployeeIds.length,
                      isDark: isDark,
                    ),
                  ],

                  // Breach banner
                  if (hasBreach) ...[
                    const SizedBox(height: AppSpacing.s3),
                    _BreachBanner(
                        geofence: geofence, isDark: isDark),
                  ],
                ],
              ),
            ),

            // ── Footer / Actions ──────────────────────────────────
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.s4, vertical: AppSpacing.s2),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: isDark
                        ? AppColors.darkBorder
                        : AppColors.gray100,
                  ),
                ),
              ),
              child: Row(
                children: [
                  // Last breach info
                  Expanded(
                    child: Row(
                      children: [
                        Icon(Icons.history_rounded,
                            size: 12,
                            color: isDark
                                ? AppColors.gray500
                                : AppColors.gray400),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            'Last: ${geofence.lastBreach}',
                            style: AppTypography.caption(
                                    color: isDark
                                        ? AppColors.gray500
                                        : AppColors.gray400)
                                .copyWith(fontSize: 10),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Action buttons
                  _IconAction(
                    icon: Icons.bar_chart_rounded,
                    color: AppColors.teal500,
                    label: 'Analytics',
                    isDark: isDark,
                    onTap: onTap,
                  ),
                  const SizedBox(width: AppSpacing.s2),
                  _IconAction(
                    icon: Icons.edit_rounded,
                    color: AppColors.primary600,
                    label: 'Edit',
                    isDark: isDark,
                    onTap: onEdit,
                  ),
                  const SizedBox(width: AppSpacing.s2),
                  _IconAction(
                    icon: Icons.delete_outline_rounded,
                    color: AppColors.dangerRose,
                    label: 'Delete',
                    isDark: isDark,
                    onTap: onDelete,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Breach Banner ───────────────────────────────────────────────────────────

class _BreachBanner extends ConsumerWidget {
  final GeofenceModel geofence;
  final bool isDark;
  const _BreachBanner({required this.geofence, required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s3, vertical: AppSpacing.s2),
      decoration: BoxDecoration(
        color: AppColors.dangerRose.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        border:
            Border.all(color: AppColors.dangerRose.withValues(alpha: 0.28)),
      ),
      child: Row(
        children: [
          const Icon(Icons.shield_rounded,
              size: 13, color: AppColors.dangerRose),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              '${geofence.violationsToday} active breach${geofence.violationsToday > 1 ? 'es' : ''} today',
              style:
                  AppTypography.caption(color: AppColors.dangerRose),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
            decoration: BoxDecoration(
              color: AppColors.dangerRose.withValues(alpha: 0.15),
              borderRadius:
                  BorderRadius.circular(AppSpacing.radiusFull),
            ),
            child: Text(
              '${geofence.violationsThisMonth} this month',
              style: AppTypography.caption(color: AppColors.dangerRose)
                  .copyWith(fontSize: 10),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Assigned Employees Row ───────────────────────────────────────────────────

class _AssignedEmployeesRow extends ConsumerWidget {
  final List<EmployeeModel> employees;
  final int totalCount;
  final bool isDark;

  const _AssignedEmployeesRow({
    required this.employees,
    required this.totalCount,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final showing = employees.take(4).toList();
    final overflow = totalCount - showing.length;

    return Row(
      children: [
        Icon(Icons.people_alt_rounded,
            size: 12,
            color: isDark ? AppColors.gray500 : AppColors.gray400),
        const SizedBox(width: 6),
        // Stacked avatars
        SizedBox(
          height: 22,
          width: showing.length * 16.0 +
              (overflow > 0 ? 24.0 : 0) +
              8,
          child: Stack(
            children: [
              ...showing.asMap().entries.map((entry) => Positioned(
                    left: entry.key * 16.0,
                    child: Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: entry.value.avatarColor
                            .withValues(alpha: 0.20),
                        border: Border.all(
                          color: isDark
                              ? AppColors.darkSurface
                              : AppColors.white,
                          width: 1.5,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        entry.value.avatarInitials,
                        style: AppTypography.caption(
                                color: entry.value.avatarColor)
                            .copyWith(fontSize: 7),
                      ),
                    ),
                  )),
              if (overflow > 0)
                Positioned(
                  left: showing.length * 16.0,
                  child: Container(
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isDark
                          ? AppColors.darkElevated
                          : AppColors.gray200,
                      border: Border.all(
                        color: isDark
                            ? AppColors.darkSurface
                            : AppColors.white,
                        width: 1.5,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '+$overflow',
                      style: AppTypography.caption(
                              color: isDark
                                  ? AppColors.gray300
                                  : AppColors.gray600)
                          .copyWith(fontSize: 7),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(width: 6),
        Text(
          '$totalCount employee${totalCount == 1 ? '' : 's'} assigned',
          style: AppTypography.caption(
              color: isDark ? AppColors.gray400 : AppColors.gray500),
        ),
      ],
    );
  }
}

// ─── Mock Map Preview ─────────────────────────────────────────────────────────

class _MockMapPreview extends ConsumerWidget {
  final GeofenceModel geofence;
  final bool isDark;
  final Animation<double> pulseAnimation;

  const _MockMapPreview({
    required this.geofence,
    required this.isDark,
    required this.pulseAnimation,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AnimatedBuilder(
      animation: pulseAnimation,
      builder: (context, _) {
        return CustomPaint(
          painter: _MapPainter(
            geofence: geofence,
            isDark: isDark,
            pulseValue: geofence.isActive ? pulseAnimation.value : 0.0,
          ),
          child: Stack(
            children: [
              // Shape & radius label
              Positioned(
                top: 8,
                left: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.55),
                    borderRadius: BorderRadius.circular(
                        AppSpacing.radiusFull),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        geofence.shape == GeofenceShape.circle
                            ? Icons.circle_outlined
                            : Icons.pentagon_outlined,
                        size: 11,
                        color: AppColors.white,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${geofence.radiusMeters.toInt()} m · ${geofence.shape == GeofenceShape.circle ? 'Circle' : 'Polygon'}',
                        style:
                            AppTypography.caption(color: AppColors.white),
                      ),
                    ],
                  ),
                ),
              ),
              // Active pulse indicator
              if (geofence.isActive)
                Positioned(
                  top: 8,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.success500
                          .withValues(alpha: 0.85),
                      borderRadius: BorderRadius.circular(
                          AppSpacing.radiusFull),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 5,
                          height: 5,
                          decoration: const BoxDecoration(
                            color: AppColors.white,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text('Live',
                            style: AppTypography.caption(
                                color: AppColors.white)),
                      ],
                    ),
                  ),
                ),
              // Site name
              Positioned(
                bottom: 8,
                right: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.55),
                    borderRadius: BorderRadius.circular(
                        AppSpacing.radiusFull),
                  ),
                  child: Text(
                    geofence.siteName.split(' — ').first,
                    style: AppTypography.caption(
                        color: AppColors.white),
                  ),
                ),
              ),
              // Violation indicator
              if (geofence.violationsToday > 0)
                Positioned(
                  bottom: 8,
                  left: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.dangerRose
                          .withValues(alpha: 0.85),
                      borderRadius: BorderRadius.circular(
                          AppSpacing.radiusFull),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.warning_rounded,
                            size: 10, color: AppColors.white),
                        const SizedBox(width: 3),
                        Text(
                            '${geofence.violationsToday} breach${geofence.violationsToday > 1 ? 'es' : ''}',
                            style: AppTypography.caption(
                                color: AppColors.white)),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _MapPainter extends CustomPainter {
  final GeofenceModel geofence;
  final bool isDark;
  final double pulseValue;

  const _MapPainter({
    required this.geofence,
    required this.isDark,
    required this.pulseValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Background
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..color =
            isDark ? const Color(0xFF1A2030) : const Color(0xFFE4EAF4),
    );

    // Grid
    final gridPaint = Paint()
      ..color = (isDark ? const Color(0xFF252E42) : const Color(0xFFCDD5E4))
      ..strokeWidth = 1;
    for (double x = 0; x < size.width; x += 30) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += 30) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // Roads
    final roadPaint = Paint()
      ..color =
          isDark ? const Color(0xFF2C3A56) : const Color(0xFFB8C3D6)
      ..strokeWidth = 7
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(0, size.height * 0.38),
        Offset(size.width, size.height * 0.38), roadPaint);
    canvas.drawLine(Offset(size.width * 0.42, 0),
        Offset(size.width * 0.42, size.height), roadPaint);

    final center = Offset(size.width * 0.50, size.height * 0.52);
    final maxRadius = math.min(size.width, size.height) * 0.37;

    // Pulse ring (only for active zones)
    if (pulseValue > 0) {
      final pulseRadius = maxRadius * (1.0 + pulseValue * 0.35);
      canvas.drawCircle(
        center,
        pulseRadius,
        Paint()
          ..color = geofence.color.withValues(alpha: 0.08 * (1 - pulseValue))
          ..style = PaintingStyle.fill,
      );
    }

    // Fill
    if (geofence.shape == GeofenceShape.circle) {
      canvas.drawCircle(
          center,
          maxRadius,
          Paint()
            ..color = geofence.color.withValues(alpha: 0.18)
            ..style = PaintingStyle.fill);
      canvas.drawCircle(
          center,
          maxRadius,
          Paint()
            ..color = geofence.color.withValues(alpha: 0.80)
            ..strokeWidth = 2
            ..style = PaintingStyle.stroke);
    } else {
      final path = _polygonPath(center, maxRadius, 6);
      canvas.drawPath(
          path,
          Paint()
            ..color = geofence.color.withValues(alpha: 0.18)
            ..style = PaintingStyle.fill);
      canvas.drawPath(
          path,
          Paint()
            ..color = geofence.color.withValues(alpha: 0.80)
            ..strokeWidth = 2
            ..style = PaintingStyle.stroke);
    }

    // Center pin
    canvas.drawCircle(center, 7, Paint()..color = geofence.color);
    canvas.drawCircle(
        center, 3.5, Paint()..color = AppColors.white);
  }

  Path _polygonPath(Offset center, double radius, int sides) {
    final path = Path();
    for (int i = 0; i < sides; i++) {
      final angle = (i * 2 * math.pi / sides) - math.pi / 2;
      final x = center.dx + radius * math.cos(angle);
      final y = center.dy + radius * math.sin(angle);
      i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
    }
    path.close();
    return path;
  }

  @override
  bool shouldRepaint(_MapPainter old) =>
      old.pulseValue != pulseValue || old.isDark != isDark;
}

// ─── Skeleton ─────────────────────────────────────────────────────────────────

class _GeofenceCardSkeleton extends ConsumerStatefulWidget {
  final bool isDark;
  const _GeofenceCardSkeleton({required this.isDark});

  @override
  ConsumerState<_GeofenceCardSkeleton> createState() =>
      _GeofenceCardSkeletonState();
}

class _GeofenceCardSkeletonState extends ConsumerState<_GeofenceCardSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _shimmer;

  @override
  void initState() {
    super.initState();
    _ctrl =
        AnimationController(vsync: this, duration: 1200.ms)
          ..repeat(reverse: true);
    _shimmer = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AnimatedBuilder(
      animation: _shimmer,
      builder: (_, _) {
        final color = Color.lerp(
          widget.isDark ? AppColors.darkSurface : AppColors.gray100,
          widget.isDark ? AppColors.darkElevated : AppColors.gray200,
          _shimmer.value,
        )!;
        return Container(
          height: 280,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            border: Border.all(
                color: widget.isDark
                    ? AppColors.darkBorder
                    : AppColors.gray200),
          ),
        );
      },
    );
  }
}

// ─── Sub-widgets ─────────────────────────────────────────────────────────────

class _KpiTile extends ConsumerWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;
  final bool isDark;
  final bool highlight;

  const _KpiTile({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
    required this.isDark,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      width: 115,
      margin: const EdgeInsets.only(right: AppSpacing.s3),
      padding: const EdgeInsets.all(AppSpacing.s3),
      decoration: BoxDecoration(
        color: highlight
            ? color.withValues(alpha: 0.08)
            : (isDark ? AppColors.darkSurface : AppColors.white),
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(
            color: highlight
                ? color.withValues(alpha: 0.30)
                : (isDark ? AppColors.darkBorder : AppColors.gray200)),
        boxShadow: AppTheme.shadowLow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(height: 5),
          Text(value, style: AppTypography.headingLg(color: color)),
          Text(
            label,
            style: AppTypography.caption(
                color:
                    isDark ? AppColors.gray400 : AppColors.gray500),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends ConsumerWidget {
  final String label;
  final IconData? icon;
  final bool isSelected;
  final bool isDark;
  final VoidCallback onTap;
  final Color? color;

  const _FilterChip({
    required this.label,
    this.icon,
    required this.isSelected,
    required this.isDark,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final active = color ?? AppColors.primary600;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: 180.ms,
        margin: const EdgeInsets.only(right: AppSpacing.s2),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: isSelected
              ? active
              : (isDark ? AppColors.darkSurface : AppColors.white),
          borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
          border: Border.all(
            color: isSelected
                ? active
                : (isDark ? AppColors.darkBorder : AppColors.gray200),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon,
                  size: 13,
                  color: isSelected
                      ? AppColors.white
                      : (isDark ? AppColors.gray400 : AppColors.gray500)),
              const SizedBox(width: 5),
            ],
            Text(
              label,
              style: AppTypography.label(
                  color: isSelected
                      ? AppColors.white
                      : (isDark
                          ? AppColors.gray300
                          : AppColors.gray700)),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoChip extends ConsumerWidget {
  final IconData icon;
  final String label;
  final bool isDark;
  final Color? color;

  const _InfoChip({
    required this.icon,
    required this.label,
    required this.isDark,
    this.color,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = color;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: c != null
            ? c.withValues(alpha: 0.10)
            : (isDark ? AppColors.darkElevated : AppColors.gray50),
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
        border: Border.all(
            color: c != null
                ? c.withValues(alpha: 0.25)
                : (isDark ? AppColors.darkBorder : AppColors.gray200)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon,
              size: 11,
              color: c ??
                  (isDark ? AppColors.gray400 : AppColors.gray500)),
          const SizedBox(width: 4),
          Text(
            label,
            style: AppTypography.caption(
                color: c ??
                    (isDark ? AppColors.gray300 : AppColors.gray600)),
          ),
        ],
      ),
    );
  }
}

class _ActiveBadge extends ConsumerWidget {
  final bool isActive;
  final Animation<double> pulseAnimation;

  const _ActiveBadge(
      {required this.isActive, required this.pulseAnimation});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AnimatedBuilder(
      animation: pulseAnimation,
      builder: (_, _) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: isActive
                ? AppColors.success500.withValues(alpha: 0.12)
                : AppColors.gray200.withValues(alpha: 0.60),
            borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: isActive
                      ? AppColors.success500
                      : AppColors.gray400,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 5),
              Text(
                isActive ? 'Active' : 'Inactive',
                style: AppTypography.caption(
                    color: isActive
                        ? AppColors.success600
                        : AppColors.gray500),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _IconAction extends ConsumerWidget {
  final IconData icon;
  final Color color;
  final String label;
  final bool isDark;
  final VoidCallback onTap;

  const _IconAction({
    required this.icon,
    required this.color,
    required this.label,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Tooltip(
      message: label,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          ),
          child: Icon(icon, size: 15, color: color),
        ),
      ),
    );
  }
}

class _EmptyState extends ConsumerWidget {
  final bool isDark;
  final bool hasQuery;

  const _EmptyState({required this.isDark, required this.hasQuery});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.s8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.s5),
              decoration: BoxDecoration(
                color: AppColors.primary600.withValues(alpha: 0.10),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.fence_rounded,
                  size: 40, color: AppColors.primary600),
            ),
            const SizedBox(height: AppSpacing.s4),
            Text(
              hasQuery ? 'No results found' : 'No geofences yet',
              style: AppTypography.headingLg(
                  color:
                      isDark ? AppColors.gray100 : AppColors.gray800),
            ),
            const SizedBox(height: AppSpacing.s2),
            Text(
              hasQuery
                  ? 'Try adjusting your search or filters.'
                  : 'Create your first geofence zone to start monitoring employee boundaries.',
              style: AppTypography.body(
                  color:
                      isDark ? AppColors.gray400 : AppColors.gray500),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
