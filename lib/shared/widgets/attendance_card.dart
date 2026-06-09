import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_typography.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/theme/app_theme.dart';
import '../models/employee_model.dart';
import '../widgets/app_avatar.dart';
import '../widgets/status_chip.dart';

class AttendanceCard extends StatelessWidget {
  final AttendanceModel attendance;
  final bool isDark;
  final VoidCallback? onTap;

  const AttendanceCard({
    super.key,
    required this.attendance,
    required this.isDark,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: AppSpacing.listRowPadding,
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
            AppAvatar(
              initials: attendance.avatarInitials,
              color: attendance.avatarColor,
              size: AppSpacing.avatarMd,
            ),
            const SizedBox(width: AppSpacing.s3),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    attendance.employeeName,
                    style: AppTypography.bodyMedium(
                      color: isDark ? AppColors.gray100 : AppColors.gray900,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      if (attendance.checkIn != null) ...[
                        Icon(Icons.login_rounded, size: 12, color: isDark ? AppColors.gray400 : AppColors.gray500),
                        const SizedBox(width: 3),
                        Text(
                          attendance.checkIn!,
                          style: AppTypography.caption(color: isDark ? AppColors.gray400 : AppColors.gray500),
                        ),
                      ] else
                        Text(
                          'Not checked in',
                          style: AppTypography.caption(color: AppColors.danger500),
                        ),
                      if (attendance.checkOut != null) ...[
                        Text(' · ', style: AppTypography.caption(color: isDark ? AppColors.gray500 : AppColors.gray400)),
                        Icon(Icons.logout_rounded, size: 12, color: isDark ? AppColors.gray400 : AppColors.gray500),
                        const SizedBox(width: 3),
                        Text(
                          attendance.checkOut!,
                          style: AppTypography.caption(color: isDark ? AppColors.gray400 : AppColors.gray500),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                AttendanceStatusChip(status: attendance.status, size: ChipSize.sm),
                const SizedBox(height: 4),
                Text(
                  attendance.duration,
                  style: AppTypography.caption(color: isDark ? AppColors.gray400 : AppColors.gray500),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
