import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/models/employee_model.dart';


class SiteListScreen extends ConsumerStatefulWidget {
  const SiteListScreen({super.key});

  @override
  ConsumerState<SiteListScreen> createState() => _SiteListScreenState();
}

class _SiteListScreenState extends ConsumerState<SiteListScreen> {
  SiteType? _selectedFilter;
  bool _activeOnly = false;
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<SiteModel> get _filtered {
    return <dynamic>[].where((s) {
      final matchesType = _selectedFilter == null || s.type == _selectedFilter;
      final matchesActive = !_activeOnly || s.isActive;
      final matchesQuery = _query.isEmpty ||
          s.name.toLowerCase().contains(_query.toLowerCase()) ||
          s.address.toLowerCase().contains(_query.toLowerCase());
      return matchesType && matchesActive && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.gray50,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // ── Header ──────────────────────────────────────────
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
                          Text('Sites',
                              style: AppTypography.display(
                                  color: isDark
                                      ? AppColors.gray50
                                      : AppColors.gray900)),
                          Text('${<dynamic>[].length} sites configured',
                              style: AppTypography.body(
                                  color: isDark
                                      ? AppColors.gray400
                                      : AppColors.gray600)),
                        ],
                      ),
                    ),
                    FilledButton.icon(
                      onPressed: () => context.push('/supervisor/sites/create'),
                      icon: const Icon(Icons.add_rounded, size: 18),
                      label: const Text('New Site'),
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
              ).animate().fadeIn(duration: 350.ms),
            ),

            // ── Search ─────────────────────────────────────────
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
                    hintText: 'Search sites…',
                    prefixIcon: Icon(Icons.search_rounded,
                        size: 20,
                        color:
                            isDark ? AppColors.gray400 : AppColors.gray500),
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
              ).animate(delay: 50.ms).fadeIn(duration: 300.ms),
            ),

            // ── Type filter chips ──────────────────────────────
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
                      isSelected: _selectedFilter == null,
                      isDark: isDark,
                      onTap: () => setState(() => _selectedFilter = null),
                    ),
                    ...SiteType.values.map((t) => _FilterChip(
                          label: t.label,
                          icon: _siteTypeIcon(t),
                          isSelected: _selectedFilter == t,
                          isDark: isDark,
                          onTap: () =>
                              setState(() => _selectedFilter = t),
                        )),
                    _FilterChip(
                      label: 'Active only',
                      icon: Icons.check_circle_rounded,
                      isSelected: _activeOnly,
                      isDark: isDark,
                      color: AppColors.success500,
                      onTap: () =>
                          setState(() => _activeOnly = !_activeOnly),
                    ),
                  ],
                ),
              ).animate(delay: 80.ms).fadeIn(duration: 300.ms),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.s3)),

            // ── Summary strip ──────────────────────────────────
            SliverToBoxAdapter(
              child: SizedBox(
                height: 88,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.s4),
                  children: [
                    _KpiTile(
                        label: 'Total Sites',
                        value: '${<dynamic>[].length}',
                        color: AppColors.primary600,
                        icon: Icons.business_rounded,
                        isDark: isDark),
                    _KpiTile(
                        label: 'Active',
                        value:
                            '${<dynamic>[].where((s) => s.isActive).length}',
                        color: AppColors.success500,
                        icon: Icons.check_circle_rounded,
                        isDark: isDark),
                    _KpiTile(
                        label: 'Breaches',
                        value:
                            '${<dynamic>[].fold(0, (s, e) => s + e.breachesToday)}',
                        color: AppColors.dangerRose,
                        icon: Icons.warning_rounded,
                        isDark: isDark),
                    _KpiTile(
                        label: 'On Site Now',
                        value:
                            '${<dynamic>[].fold(0, (s, e) => s + e.currentEmployees)}',
                        color: AppColors.teal500,
                        icon: Icons.person_pin_rounded,
                        isDark: isDark),
                  ],
                ),
              ).animate(delay: 100.ms).fadeIn(duration: 300.ms),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.s2)),

            // ── Site cards ─────────────────────────────────────
            _filtered.isEmpty
                ? SliverFillRemaining(
                    child: _EmptyState(isDark: isDark),
                  )
                : SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final site = _filtered[index];
                        return Padding(
                          padding: const EdgeInsets.fromLTRB(AppSpacing.s4,
                              0, AppSpacing.s4, AppSpacing.s3),
                          child: _SiteCard(
                            site: site,
                            isDark: isDark,
                            onTap: () => context.push(
                                '/supervisor/sites/${site.id}'),
                          )
                              .animate(
                                  delay: Duration(
                                      milliseconds: index * 55))
                              .fadeIn(duration: 300.ms)
                              .slideY(begin: 0.1, end: 0),
                        );
                      },
                      childCount: _filtered.length,
                    ),
                  ),

            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.s16)),
          ],
        ),
      ),
    );
  }
}

// ─── Site Card ────────────────────────────────────────────────────────────────

class _SiteCard extends ConsumerWidget {
  final SiteModel site;
  final bool isDark;
  final VoidCallback onTap;

  const _SiteCard(
      {required this.site, required this.isDark, required this.onTap});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final complianceColor = site.complianceRate >= 90
        ? AppColors.success500
        : site.complianceRate >= 70
            ? AppColors.amber500
            : AppColors.danger500;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : AppColors.white,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(
            color: site.breachesToday > 0
                ? AppColors.dangerRose.withValues(alpha: 0.4)
                : (isDark ? AppColors.darkBorder : AppColors.gray200),
          ),
          boxShadow: AppTheme.shadowLow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Card header band
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.s4, vertical: AppSpacing.s3),
              decoration: BoxDecoration(
                color: _siteTypeColor(site.type).withValues(alpha: isDark ? 0.15 : 0.07),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(AppSpacing.radiusLg),
                  topRight: Radius.circular(AppSpacing.radiusLg),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: _siteTypeColor(site.type).withValues(alpha: 0.15),
                      borderRadius:
                          BorderRadius.circular(AppSpacing.radiusSm),
                    ),
                    child: Icon(_siteTypeIcon(site.type),
                        size: 18, color: _siteTypeColor(site.type)),
                  ),
                  const SizedBox(width: AppSpacing.s3),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(site.name,
                            style: AppTypography.heading(
                                color: isDark
                                    ? AppColors.gray50
                                    : AppColors.gray900),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis),
                        Text(site.type.label,
                            style: AppTypography.caption(
                                color: _siteTypeColor(site.type))),
                      ],
                    ),
                  ),
                  _StatusBadge(isActive: site.isActive),
                ],
              ),
            ),

            // Body
            Padding(
              padding: const EdgeInsets.all(AppSpacing.s4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.location_on_rounded,
                          size: 13,
                          color: isDark
                              ? AppColors.gray400
                              : AppColors.gray500),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(site.address,
                            style: AppTypography.caption(
                                color: isDark
                                    ? AppColors.gray400
                                    : AppColors.gray500),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.s3),

                  // Stat row
                  Row(
                    children: [
                      _StatPill(
                        icon: Icons.people_rounded,
                        label:
                            '${site.currentEmployees}/${site.totalAssigned}',
                        color: AppColors.primary600,
                        isDark: isDark,
                      ),
                      const SizedBox(width: AppSpacing.s2),
                      _StatPill(
                        icon: Icons.task_alt_rounded,
                        label: '${site.openTasks} tasks',
                        color: AppColors.amber500,
                        isDark: isDark,
                      ),
                      if (site.breachesToday > 0) ...[
                        const SizedBox(width: AppSpacing.s2),
                        _StatPill(
                          icon: Icons.shield_rounded,
                          label: '${site.breachesToday} breach',
                          color: AppColors.dangerRose,
                          isDark: isDark,
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: AppSpacing.s3),

                  // Compliance bar
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Compliance',
                                    style: AppTypography.caption(
                                        color: isDark
                                            ? AppColors.gray400
                                            : AppColors.gray500)),
                                Text(
                                    '${site.complianceRate.toStringAsFixed(0)}%',
                                    style: AppTypography.caption(
                                        color: complianceColor)
                                        .copyWith(
                                            fontWeight: FontWeight.w700)),
                              ],
                            ),
                            const SizedBox(height: 4),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusFull),
                              child: LinearProgressIndicator(
                                value: site.complianceRate / 100,
                                minHeight: 5,
                                backgroundColor: isDark
                                    ? AppColors.darkElevated
                                    : AppColors.gray100,
                                valueColor:
                                    AlwaysStoppedAnimation(complianceColor),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSpacing.s4),
                      // Geofence status
                      Column(
                        children: [
                          Icon(
                            site.geofenceEnabled
                                ? Icons.gps_fixed_rounded
                                : Icons.gps_off_rounded,
                            size: 16,
                            color: site.geofenceEnabled
                                ? AppColors.success500
                                : AppColors.gray400,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            site.geofenceEnabled ? 'Fence ON' : 'Fence OFF',
                            style: AppTypography.caption(
                                color: site.geofenceEnabled
                                    ? AppColors.success500
                                    : AppColors.gray400),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Footer
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.s4, vertical: AppSpacing.s2),
              decoration: BoxDecoration(
                border: Border(
                    top: BorderSide(
                        color: isDark
                            ? AppColors.darkBorder
                            : AppColors.gray100)),
              ),
              child: Row(
                children: [
                  Icon(Icons.access_time_rounded,
                      size: 11,
                      color: isDark ? AppColors.gray500 : AppColors.gray400),
                  const SizedBox(width: 4),
                  Text('Last visit: ${site.lastVisit}',
                      style: AppTypography.caption(
                          color: isDark
                              ? AppColors.gray500
                              : AppColors.gray400)),
                  const Spacer(),
                  Icon(Icons.chevron_right_rounded,
                      size: 16,
                      color: isDark ? AppColors.gray600 : AppColors.gray300),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Helpers ─────────────────────────────────────────────────────────────────

IconData _siteTypeIcon(SiteType type) {
  switch (type) {
    case SiteType.warehouse:       return Icons.warehouse_rounded;
    case SiteType.farm:            return Icons.agriculture_rounded;
    case SiteType.biomassSite:     return Icons.energy_savings_leaf_rounded;
    case SiteType.collectionCenter:return Icons.store_rounded;
    case SiteType.office:          return Icons.business_rounded;
  }
}

Color _siteTypeColor(SiteType type) {
  switch (type) {
    case SiteType.warehouse:       return AppColors.amber500;
    case SiteType.farm:            return AppColors.success500;
    case SiteType.biomassSite:     return AppColors.teal500;
    case SiteType.collectionCenter:return AppColors.violet500;
    case SiteType.office:          return AppColors.primary600;
  }
}

// ─── Sub-widgets ─────────────────────────────────────────────────────────────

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
        duration: const Duration(milliseconds: 180),
        margin: const EdgeInsets.only(right: AppSpacing.s2),
        padding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: isSelected
              ? active
              : (isDark ? AppColors.darkSurface : AppColors.white),
          borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
          border: Border.all(
              color: isSelected
                  ? active
                  : (isDark ? AppColors.darkBorder : AppColors.gray200)),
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
            Text(label,
                style: AppTypography.label(
                    color: isSelected
                        ? AppColors.white
                        : (isDark ? AppColors.gray300 : AppColors.gray700))),
          ],
        ),
      ),
    );
  }
}

class _KpiTile extends ConsumerWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;
  final bool isDark;

  const _KpiTile(
      {required this.label,
      required this.value,
      required this.color,
      required this.icon,
      required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      width: 110,
      margin: const EdgeInsets.only(right: AppSpacing.s3),
      padding: const EdgeInsets.all(AppSpacing.s3),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.white,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(
            color: isDark ? AppColors.darkBorder : AppColors.gray200),
        boxShadow: AppTheme.shadowLow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(height: 4),
          Text(value, style: AppTypography.headingLg(color: color)),
          Text(label,
              style: AppTypography.caption(
                  color: isDark ? AppColors.gray400 : AppColors.gray500)),
        ],
      ),
    );
  }
}

class _StatPill extends ConsumerWidget {
  final IconData icon;
  final String label;
  final Color color;
  final bool isDark;

  const _StatPill(
      {required this.icon,
      required this.label,
      required this.color,
      required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding:
          const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 11, color: color),
          const SizedBox(width: 4),
          Text(label, style: AppTypography.caption(color: color)),
        ],
      ),
    );
  }
}

class _StatusBadge extends ConsumerWidget {
  final bool isActive;
  const _StatusBadge({required this.isActive});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isActive
            ? AppColors.success500.withValues(alpha: 0.12)
            : AppColors.gray200,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: isActive ? AppColors.success500 : AppColors.gray400,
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
  }
}

class _EmptyState extends ConsumerWidget {
  final bool isDark;
  const _EmptyState({required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.s5),
            decoration: BoxDecoration(
              color: AppColors.primary600.withValues(alpha: 0.10),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.business_rounded,
                size: 40, color: AppColors.primary600),
          ),
          const SizedBox(height: AppSpacing.s4),
          Text('No sites found',
              style: AppTypography.headingLg(
                  color: isDark ? AppColors.gray100 : AppColors.gray800)),
          const SizedBox(height: AppSpacing.s2),
          Text('Try adjusting your filters.',
              style: AppTypography.body(
                  color: isDark ? AppColors.gray400 : AppColors.gray500)),
        ],
      ),
    );
  }
}
