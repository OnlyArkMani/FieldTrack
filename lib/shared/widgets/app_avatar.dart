import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_typography.dart';
import '../../core/constants/app_spacing.dart';

class AppAvatar extends StatelessWidget {
  final String initials;
  final Color color;
  final double size;
  final EmployeeStatus? status;
  final bool showStatusRing;

  const AppAvatar({
    super.key,
    required this.initials,
    required this.color,
    this.size = AppSpacing.avatarMd,
    this.status,
    this.showStatusRing = false,
  });

  Color get _ringColor {
    if (status == null) return Colors.transparent;
    final colors = AppColors.getStatusColors(status!);
    return colors.dot;
  }

  @override
  Widget build(BuildContext context) {
    final innerSize = showStatusRing ? size - 8 : size;

    Widget avatar = Container(
      width: innerSize,
      height: innerSize,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        shape: BoxShape.circle,
        border: Border.all(color: color.withValues(alpha: 0.30), width: 1.5),
      ),
      alignment: Alignment.center,
      child: Text(
        initials,
        style: AppTypography.label(color: color).copyWith(
          fontSize: innerSize * 0.36,
          fontWeight: FontWeight.w700,
        ),
      ),
    );

    if (!showStatusRing || status == null) return avatar;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: _ringColor,
          width: 2.5,
        ),
      ),
      padding: const EdgeInsets.all(2),
      child: avatar,
    );
  }
}
