import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_theme.dart';

class AdminShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  const AdminShell({super.key, required this.navigationShell});

  static const _navItems = [
    _SideNavItem(icon: Icons.dashboard_rounded, label: 'Overview'),
    _SideNavItem(icon: Icons.map_rounded, label: 'Live Map'),
    _SideNavItem(icon: Icons.access_time_rounded, label: 'Attendance'),
    _SideNavItem(icon: Icons.people_rounded, label: 'Team'),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isWide = MediaQuery.of(context).size.width > 768;

    if (isWide) {
      return Scaffold(
        backgroundColor: isDark ? AppColors.darkBg : AppColors.gray50,
        body: Row(
          children: [
            _Sidebar(navigationShell: navigationShell, navItems: _navItems, isDark: isDark),
            Expanded(child: navigationShell),
          ],
        ),
      );
    }

    // Mobile: bottom nav
    return Scaffold(
      extendBody: true,
      body: navigationShell,
      bottomNavigationBar: SafeArea(
        child: Container(
          margin: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkSurface : AppColors.white.withValues(alpha: 0.95),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: isDark ? AppColors.darkBorder : AppColors.white.withValues(alpha: 0.5),
              width: 1.5,
            ),
            boxShadow: AppTheme.shadowOverlay,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: SizedBox(
            height: AppSpacing.bottomNavHeight,
            child: Row(
              children: List.generate(_navItems.length, (index) {
                final isSelected = navigationShell.currentIndex == index;
                return Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => navigationShell.goBranch(index, initialLocation: index == navigationShell.currentIndex),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          _navItems[index].icon,
                          size: 22,
                          color: isSelected ? AppColors.primary600 : (isDark ? AppColors.gray500 : AppColors.gray400),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _navItems[index].label,
                          style: AppTypography.caption(
                            color: isSelected ? AppColors.primary600 : (isDark ? AppColors.gray500 : AppColors.gray400),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    ),
  );
  }
}

class _Sidebar extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  final List<_SideNavItem> navItems;
  final bool isDark;

  const _Sidebar({
    required this.navigationShell,
    required this.navItems,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSpacing.sidebarWidth,
      height: double.infinity,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.white,
        border: Border(
          right: BorderSide(color: isDark ? AppColors.darkBorder : AppColors.gray200),
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: AppSpacing.s6),
          // Logo
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: AppColors.primary600,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.location_on_rounded, color: AppColors.white, size: 18),
                ),
                const SizedBox(width: AppSpacing.s3),
                Text(
                  'FieldTrack',
                  style: AppTypography.heading(color: isDark ? AppColors.gray50 : AppColors.gray900),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.s2),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4),
            child: Text(
              'Admin Portal',
              style: AppTypography.caption(color: isDark ? AppColors.gray500 : AppColors.gray400),
            ),
          ),
          const SizedBox(height: AppSpacing.s6),
          Divider(height: 1, color: isDark ? AppColors.darkBorder : AppColors.gray200),
          const SizedBox(height: AppSpacing.s4),
          // Nav items
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s3),
              itemCount: navItems.length,
              itemBuilder: (context, index) {
                final isSelected = navigationShell.currentIndex == index;
                return GestureDetector(
                  onTap: () => navigationShell.goBranch(
                    index,
                    initialLocation: index == navigationShell.currentIndex,
                  ),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.only(bottom: AppSpacing.s1),
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.s3,
                      vertical: AppSpacing.s3,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary600 : Colors.transparent,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          navItems[index].icon,
                          size: 20,
                          color: isSelected
                              ? AppColors.white
                              : (isDark ? AppColors.gray400 : AppColors.gray600),
                        ),
                        const SizedBox(width: AppSpacing.s3),
                        Text(
                          navItems[index].label,
                          style: AppTypography.body(
                            color: isSelected
                                ? AppColors.white
                                : (isDark ? AppColors.gray300 : AppColors.gray700),
                          ).copyWith(
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          // Bottom user
          Divider(height: 1, color: isDark ? AppColors.darkBorder : AppColors.gray200),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.s4),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: AppColors.primary600.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text('AD', style: AppTypography.label(color: AppColors.primary600)),
                  ),
                ),
                const SizedBox(width: AppSpacing.s3),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Admin User',
                        style: AppTypography.bodySm(
                          color: isDark ? AppColors.gray100 : AppColors.gray900,
                        ).copyWith(fontWeight: FontWeight.w600),
                      ),
                      Text(
                        'admin@fieldtrack.io',
                        style: AppTypography.caption(
                          color: isDark ? AppColors.gray400 : AppColors.gray500,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.more_horiz_rounded,
                  size: 18,
                  color: isDark ? AppColors.gray500 : AppColors.gray400,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SideNavItem {
  final IconData icon;
  final String label;
  const _SideNavItem({required this.icon, required this.label});
}
