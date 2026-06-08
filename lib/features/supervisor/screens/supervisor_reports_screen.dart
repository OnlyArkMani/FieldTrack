import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_theme.dart';

import '../../../shared/widgets/attendance_card.dart';

class SupervisorReportsScreen extends ConsumerWidget {
  const SupervisorReportsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.gray50,
      appBar: AppBar(
        title: const Text('Reports'),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.download_rounded, size: 20)),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.s4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _MetricBox(
                          label: 'Attendance Rate',
                          value: '${(0.0).toStringAsFixed(1)}%',
                          color: AppColors.success500,
                          isDark: isDark,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.s3),
                      Expanded(
                        child: _MetricBox(
                          label: 'Team Size',
                          value: '${<dynamic>[]}',
                          color: AppColors.primary600,
                          isDark: isDark,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.s4),
                  Text('Today Attendance', style: AppTypography.heading(color: isDark ? AppColors.gray50 : AppColors.gray900)),
                  const SizedBox(height: AppSpacing.s3),
                ],
              ),
            ).animate().fadeIn(duration: 400.ms),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return Padding(
                  padding: const EdgeInsets.fromLTRB(AppSpacing.s4, 0, AppSpacing.s4, AppSpacing.s2),
                  child: AttendanceCard(attendance: <dynamic>[][index], isDark: isDark)
                      .animate(delay: Duration(milliseconds: index * 60))
                      .fadeIn(duration: 300.ms),
                );
              },
              childCount: <dynamic>[].length,
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.s8)),
        ],
      ),
    );
  }
}

class _MetricBox extends ConsumerWidget {
  final String label;
  final String value;
  final Color color;
  final bool isDark;
  const _MetricBox({required this.label, required this.value, required this.color, required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s4),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.white,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.gray200),
        boxShadow: AppTheme.shadowLow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label.toUpperCase(), style: AppTypography.labelCaps(color: isDark ? AppColors.gray400 : AppColors.gray500)),
          const SizedBox(height: AppSpacing.s2),
          Text(value, style: AppTypography.displayLg(color: color)),
        ],
      ),
    );
  }
}
