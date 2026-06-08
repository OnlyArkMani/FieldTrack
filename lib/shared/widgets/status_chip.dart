import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_typography.dart';
import '../../core/constants/app_spacing.dart';
import '../models/employee_model.dart';

enum ChipSize { sm, md, lg }

class StatusChip extends StatelessWidget {
  final EmployeeStatus status;
  final ChipSize size;
  final bool showPulse;

  const StatusChip({
    super.key,
    required this.status,
    this.size = ChipSize.md,
    this.showPulse = true,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.getStatusColors(status);
    final isPulsing = status.isPulsing && showPulse;

    EdgeInsets padding;
    double fontSize;
    double dotSize;

    switch (size) {
      case ChipSize.sm:
        padding = AppSpacing.chipPaddingSm;
        fontSize = 11;
        dotSize = 5;
        break;
      case ChipSize.md:
        padding = AppSpacing.chipPaddingMd;
        fontSize = 12;
        dotSize = 6;
        break;
      case ChipSize.lg:
        padding = AppSpacing.chipPaddingLg;
        fontSize = 13;
        dotSize = 7;
        break;
    }

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
        border: Border.all(color: colors.border, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _StatusDot(
            color: colors.dot,
            size: dotSize,
            isPulsing: isPulsing,
          ),
          const SizedBox(width: 6),
          Text(
            status.label,
            style: AppTypography.label(color: colors.text).copyWith(
              fontSize: fontSize,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusDot extends ConsumerStatefulWidget {
  final Color color;
  final double size;
  final bool isPulsing;

  const _StatusDot({
    required this.color,
    required this.size,
    required this.isPulsing,
  });

  @override
  ConsumerState<_StatusDot> createState() => _StatusDotState();
}

class _StatusDotState extends ConsumerState<_StatusDot>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnim;
  late Animation<double> _opacityAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _scaleAnim = Tween<double>(begin: 1.0, end: 2.2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _opacityAnim = Tween<double>(begin: 0.7, end: 0.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    if (widget.isPulsing) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.isPulsing) {
      return Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          color: widget.color,
          shape: BoxShape.circle,
        ),
      );
    }

    return SizedBox(
      width: widget.size * 2.5,
      height: widget.size * 2.5,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) => Transform.scale(
              scale: _scaleAnim.value,
              child: Opacity(
                opacity: _opacityAnim.value,
                child: Container(
                  width: widget.size,
                  height: widget.size,
                  decoration: BoxDecoration(
                    color: widget.color,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          ),
          Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              color: widget.color,
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }
}

/// Attendance status chip variant
class AttendanceStatusChip extends StatelessWidget {
  final AttendanceStatus status;
  final ChipSize size;

  const AttendanceStatusChip({
    super.key,
    required this.status,
    this.size = ChipSize.md,
  });

  Color get _backgroundColor {
    switch (status) {
      case AttendanceStatus.onTime:
        return AppColors.success50;
      case AttendanceStatus.late:
        return AppColors.danger50;
      case AttendanceStatus.absent:
        return AppColors.danger50;
      case AttendanceStatus.halfDay:
        return AppColors.warning50;
      case AttendanceStatus.onLeave:
        return AppColors.info50;
    }
  }

  Color get _textColor {
    switch (status) {
      case AttendanceStatus.onTime:
        return AppColors.success700;
      case AttendanceStatus.late:
        return const Color(0xFF991B1B);
      case AttendanceStatus.absent:
        return const Color(0xFF991B1B);
      case AttendanceStatus.halfDay:
        return const Color(0xFF92400E);
      case AttendanceStatus.onLeave:
        return const Color(0xFF1E40AF);
    }
  }

  Color get _borderColor {
    switch (status) {
      case AttendanceStatus.onTime:
        return AppColors.success400;
      case AttendanceStatus.late:
        return AppColors.danger400;
      case AttendanceStatus.absent:
        return AppColors.danger400;
      case AttendanceStatus.halfDay:
        return AppColors.warning400;
      case AttendanceStatus.onLeave:
        return AppColors.info400;
    }
  }

  String get _label {
    switch (status) {
      case AttendanceStatus.onTime:
        return 'On Time';
      case AttendanceStatus.late:
        return 'Late';
      case AttendanceStatus.absent:
        return 'Absent';
      case AttendanceStatus.halfDay:
        return 'Half Day';
      case AttendanceStatus.onLeave:
        return 'On Leave';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: size == ChipSize.sm ? AppSpacing.chipPaddingSm : AppSpacing.chipPaddingMd,
      decoration: BoxDecoration(
        color: _backgroundColor,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
        border: Border.all(color: _borderColor, width: 1),
      ),
      child: Text(
        _label,
        style: AppTypography.label(color: _textColor).copyWith(
          fontSize: size == ChipSize.sm ? 11 : 12,
        ),
      ),
    );
  }
}

/// Task priority chip
class PriorityChip extends StatelessWidget {
  final TaskPriority priority;

  const PriorityChip({super.key, required this.priority});

  @override
  Widget build(BuildContext context) {
    Color bg, text, border;
    String label;
    switch (priority) {
      case TaskPriority.high:
        bg = AppColors.danger50;
        text = const Color(0xFF991B1B);
        border = AppColors.danger400;
        label = 'High';
        break;
      case TaskPriority.medium:
        bg = AppColors.warning50;
        text = const Color(0xFF92400E);
        border = AppColors.warning400;
        label = 'Medium';
        break;
      case TaskPriority.low:
        bg = AppColors.success50;
        text = AppColors.success700;
        border = AppColors.success400;
        label = 'Low';
        break;
    }
    return Container(
      padding: AppSpacing.chipPaddingSm,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
        border: Border.all(color: border, width: 1),
      ),
      child: Text(
        label,
        style: AppTypography.label(color: text).copyWith(fontSize: 11),
      ),
    );
  }
}
