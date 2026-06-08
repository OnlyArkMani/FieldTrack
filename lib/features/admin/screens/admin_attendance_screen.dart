import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';

import '../../../shared/widgets/attendance_card.dart';

class AdminAttendanceScreen extends ConsumerWidget {
  const AdminAttendanceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.gray50,
      appBar: AppBar(
        title: const Text('Attendance'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.calendar_today_rounded, size: 20),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.download_rounded, size: 20),
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter chip row
          Container(
            color: isDark ? AppColors.darkSurface : AppColors.white,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.s4,
              vertical: AppSpacing.s3,
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _FilterTab(
                    label: 'All (${<dynamic>[].length})',
                    isSelected: true,
                    isDark: isDark,
                  ),
                  _FilterTab(
                    label: 'On Time (3)',
                    isSelected: false,
                    isDark: isDark,
                  ),
                  _FilterTab(
                    label: 'Late (1)',
                    isSelected: false,
                    isDark: isDark,
                  ),
                  _FilterTab(
                    label: 'Absent (1)',
                    isSelected: false,
                    isDark: isDark,
                  ),
                ],
              ),
            ),
          ),

          // Attendance list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(AppSpacing.s4),
              itemCount: <dynamic>[].length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.s3),
                  child: AttendanceCard(
                    attendance: <dynamic>[][index],
                    isDark: isDark,
                  )
                      .animate(delay: Duration(milliseconds: index * 60))
                      .fadeIn(duration: 300.ms),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterTab extends ConsumerWidget {
  final String label;
  final bool isSelected;
  final bool isDark;

  const _FilterTab({
    required this.label,
    required this.isSelected,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      margin: const EdgeInsets.only(right: AppSpacing.s2),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: isSelected
            ? AppColors.primary600
            : (isDark ? AppColors.darkElevated : AppColors.gray100),
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
      ),
      child: Text(
        label,
        style: AppTypography.label(
          color: isSelected
              ? AppColors.white
              : (isDark ? AppColors.gray300 : AppColors.gray600),
        ),
      ),
    );
  }
}
