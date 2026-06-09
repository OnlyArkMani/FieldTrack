import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/router/app_router.dart';

class EmployeeShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const EmployeeShell({super.key, required this.navigationShell});

  static const _tabs = [
    _NavItem(icon: Icons.home_rounded, label: 'Home', route: AppRoutes.employeeHome),
    _NavItem(icon: Icons.map_rounded, label: 'Map', route: AppRoutes.employeeMap),
    _NavItem(icon: Icons.task_alt_rounded, label: 'Tasks', route: AppRoutes.employeeTasks),
    _NavItem(icon: Icons.history_rounded, label: 'History', route: AppRoutes.employeeHistory),
    _NavItem(icon: Icons.person_rounded, label: 'Profile', route: AppRoutes.employeeProfile),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final currentIndex = navigationShell.currentIndex;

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
              children: List.generate(_tabs.length, (index) {
                final tab = _tabs[index];
                final isSelected = currentIndex == index;
                return Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => navigationShell.goBranch(
                      index,
                      initialLocation: index == currentIndex,
                    ),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.primary100
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusFull,
                              ),
                            ),
                            child: Icon(
                              tab.icon,
                              size: 22,
                              color: isSelected
                                  ? AppColors.primary600
                                  : (isDark ? AppColors.gray500 : AppColors.gray400),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            tab.label,
                            style: AppTypography.caption(
                              color: isSelected
                                  ? AppColors.primary600
                                  : (isDark ? AppColors.gray500 : AppColors.gray400),
                            ).copyWith(
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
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

class _NavItem {
  final IconData icon;
  final String label;
  final String route;
  const _NavItem({required this.icon, required this.label, required this.route});
}
