import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_theme.dart';

class SupervisorShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  const SupervisorShell({super.key, required this.navigationShell});

  static const _tabs = [
    _NavItem(icon: Icons.dashboard_rounded, label: 'Dashboard'),
    _NavItem(icon: Icons.map_rounded, label: 'Map'),
    _NavItem(icon: Icons.notifications_rounded, label: 'Alerts'),
    _NavItem(icon: Icons.bar_chart_rounded, label: 'Reports'),
    _NavItem(icon: Icons.business_rounded, label: 'Sites'),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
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
                final isSelected = navigationShell.currentIndex == index;
                return Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => navigationShell.goBranch(index, initialLocation: index == navigationShell.currentIndex),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.primary100 : Colors.transparent,
                            borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                          ),
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Icon(_tabs[index].icon, size: 22, color: isSelected ? AppColors.primary600 : (isDark ? AppColors.gray500 : AppColors.gray400)),
                              if (index == 2 && !isSelected)
                                Positioned(
                                  right: -4,
                                  top: -4,
                                  child: Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppColors.dangerRose, shape: BoxShape.circle)),
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(_tabs[index].label, style: AppTypography.caption(color: isSelected ? AppColors.primary600 : (isDark ? AppColors.gray500 : AppColors.gray400)).copyWith(fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500)),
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

class _NavItem {
  final IconData icon;
  final String label;
  const _NavItem({required this.icon, required this.label});
}
