import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/models/employee_model.dart';

import '../../../shared/widgets/app_avatar.dart';
import '../../../shared/widgets/status_chip.dart';
import '../presentation/providers/supervisor_provider.dart';

class ComplianceViolationDetailScreen extends ConsumerStatefulWidget {
  final String violationId;

  const ComplianceViolationDetailScreen({
    super.key,
    required this.violationId,
  });

  @override
  ConsumerState<ComplianceViolationDetailScreen> createState() =>
      _ComplianceViolationDetailScreenState();
}

class _ComplianceViolationDetailScreenState extends ConsumerState<ComplianceViolationDetailScreen> {
  late ViolationModel? _violation;
  late EmployeeModel? _employee;
  bool _isResolved = false;

  @override
  void initState() {
    super.initState();
    try {
      _violation = <dynamic>[].firstWhere(
        (v) => v.id == widget.violationId,
      );
    } catch (_) {
      _violation = null;
    }
    if (_violation != null) {
      _isResolved = _violation!.isResolved;
      try {
        _employee = (ref.watch(teamMembersProvider('default-team')).valueOrNull ?? []).firstWhere(
          (e) => e.id == _violation!.employeeId,
        );
      } catch (_) {
        _employee = null;
      }
    }
  }

  EmployeeStatus get _employeeStatus =>
      _employee?.status ?? EmployeeStatus.offline;

  bool get _isBreach =>
      _violation?.type == ViolationType.geofenceBreach ||
      _violation?.type == ViolationType.outsideSite;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (_violation == null) {
      return Scaffold(
        backgroundColor: isDark ? AppColors.darkBg : AppColors.gray50,
        appBar: AppBar(
          title: const Text('Violation Not Found'),
        ),
        body: Center(
          child: Text(
            'Violation #${widget.violationId} not found.',
            style: AppTypography.body(
              color: isDark ? AppColors.gray400 : AppColors.gray500,
            ),
          ),
        ),
      );
    }

    final violation = _violation!;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.gray50,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // ── Sliver App Bar ─────────────────────────────────────────
          _ViolationSliverAppBar(
            violation: violation,
            isResolved: _isResolved,
            isDark: isDark,
          ),

          // ── Employee Info Card ──────────────────────────────────────
          SliverToBoxAdapter(
            child: _EmployeeInfoCard(
              violation: violation,
              employee: _employee,
              employeeStatus: _employeeStatus,
              isDark: isDark,
            ),
          ),

          // ── Violation Details Card ──────────────────────────────────
          SliverToBoxAdapter(
            child: _ViolationDetailsCard(
              violation: violation,
              isResolved: _isResolved,
              isDark: isDark,
            ),
          ),

          // ── Notes Card ─────────────────────────────────────────────
          if (violation.notes != null)
            SliverToBoxAdapter(
              child: _NotesCard(
                notes: violation.notes!,
                isDark: isDark,
              ),
            ),

          // ── Map Preview ────────────────────────────────────────────
          SliverToBoxAdapter(
            child: _GeofenceMapPreview(
              isBreach: _isBreach,
              isDark: isDark,
            ),
          ),

          // ── Action Buttons ─────────────────────────────────────────
          if (!_isResolved)
            SliverToBoxAdapter(
              child: _ActionButtons(
                isDark: isDark,
                onMarkResolved: _handleMarkResolved,
                onEscalate: _handleEscalate,
              ),
            ),

          const SliverToBoxAdapter(
            child: SizedBox(height: AppSpacing.s10),
          ),
        ],
      ),
    );
  }

  void _handleMarkResolved() {
    HapticFeedback.mediumImpact();
    setState(() => _isResolved = true);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle_rounded,
                color: AppColors.success500, size: 18),
            const SizedBox(width: 8),
            Text(
              'Violation marked as resolved.',
              style: AppTypography.bodyMedium(color: AppColors.gray50),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF1A1A1F),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          side: const BorderSide(color: AppColors.success500, width: 1),
        ),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _handleEscalate() {
    HapticFeedback.heavyImpact();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.escalator_warning_rounded,
                color: AppColors.dangerRose, size: 18),
            const SizedBox(width: 8),
            Text(
              'Violation escalated to Admin.',
              style: AppTypography.bodyMedium(color: AppColors.gray50),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF1A1A1F),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          side: const BorderSide(color: AppColors.dangerRose, width: 1),
        ),
        duration: const Duration(seconds: 3),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Sliver App Bar
// ─────────────────────────────────────────────────────────────────────────────

class _ViolationSliverAppBar extends ConsumerWidget {
  final ViolationModel violation;
  final bool isResolved;
  final bool isDark;

  const _ViolationSliverAppBar({
    required this.violation,
    required this.isResolved,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final typeColor = violation.type.color;

    return SliverAppBar(
      expandedHeight: 160,
      pinned: true,
      backgroundColor:
          isDark ? AppColors.darkSurface : AppColors.white,
      foregroundColor: isDark ? AppColors.gray50 : AppColors.gray900,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: IconButton(
        icon: Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: isDark
                ? AppColors.darkElevated
                : AppColors.gray100,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 16,
            color: isDark ? AppColors.gray200 : AppColors.gray700,
          ),
        ),
        onPressed: () => Navigator.of(context).maybePop(),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: AppSpacing.s4),
          child: Center(
            child: _StatusBadge(isResolved: isResolved),
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: const EdgeInsets.only(
          left: AppSpacing.s4,
          bottom: AppSpacing.s4,
        ),
        title: Text(
          violation.type.label,
          style: AppTypography.headingLg(
            color: isDark ? AppColors.gray50 : AppColors.gray900,
          ),
        ),
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
              colors: [
                typeColor.withValues(alpha: 0.15),
                isDark
                    ? AppColors.darkSurface
                    : AppColors.white,
              ],
            ),
          ),
          child: Stack(
            children: [
              // Decorative radial blob
              Positioned(
                top: -30,
                right: -30,
                child: Container(
                  width: 160,
                  height: 160,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: typeColor.withValues(alpha: 0.10),
                  ),
                ),
              ),
              // Violation ID chip
              Positioned(
                top: 70,
                right: AppSpacing.s4,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.s3,
                    vertical: AppSpacing.s1,
                  ),
                  decoration: BoxDecoration(
                    color: typeColor.withValues(alpha: 0.12),
                    borderRadius:
                        BorderRadius.circular(AppSpacing.radiusFull),
                    border: Border.all(
                      color: typeColor.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Text(
                    '#${violation.id}',
                    style: AppTypography.mono(color: typeColor)
                        .copyWith(fontSize: 11),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusBadge extends ConsumerWidget {
  final bool isResolved;

  const _StatusBadge({required this.isResolved});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s3,
        vertical: AppSpacing.s1 + 2,
      ),
      decoration: BoxDecoration(
        color: isResolved
            ? AppColors.success50
            : AppColors.danger50,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
        border: Border.all(
          color: isResolved
              ? AppColors.success400
              : AppColors.danger400,
        ),
      ),
      child: Text(
        isResolved ? 'RESOLVED' : 'ACTION REQUIRED',
        style: AppTypography.labelCaps(
          color: isResolved
              ? AppColors.success700
              : const Color(0xFF991B1B),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Employee Info Card
// ─────────────────────────────────────────────────────────────────────────────

class _EmployeeInfoCard extends ConsumerWidget {
  final ViolationModel violation;
  final EmployeeModel? employee;
  final EmployeeStatus employeeStatus;
  final bool isDark;

  const _EmployeeInfoCard({
    required this.violation,
    required this.employee,
    required this.employeeStatus,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s4, AppSpacing.s4, AppSpacing.s4, 0,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : AppColors.white,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border: Border.all(
            color: isDark ? AppColors.darkBorder : AppColors.gray200,
          ),
          boxShadow: AppTheme.shadowLow,
        ),
        padding: AppSpacing.cardPadding,
        child: Column(
          children: [
            Row(
              children: [
                // Large avatar with status ring
                AppAvatar(
                  initials: violation.employeeInitials,
                  color: violation.employeeColor,
                  size: 72,
                  status: employeeStatus,
                  showStatusRing: true,
                ),
                const SizedBox(width: AppSpacing.s4),

                // Employee info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        violation.employeeName,
                        style: AppTypography.headingLg(
                          color: isDark
                              ? AppColors.gray50
                              : AppColors.gray900,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        violation.employeeRole,
                        style: AppTypography.body(
                          color: isDark
                              ? AppColors.gray400
                              : AppColors.gray500,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        violation.employeeId,
                        style: AppTypography.mono(
                          color: isDark
                              ? AppColors.gray500
                              : AppColors.gray400,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.s2),
                      StatusChip(
                        status: employeeStatus,
                        size: ChipSize.sm,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.s4),

            // Action buttons
            Row(
              children: [
                Expanded(
                  child: _ActionButton(
                    icon: Icons.notifications_active_rounded,
                    label: 'Ping Employee',
                    color: AppColors.primary600,
                    isOutlined: true,
                    onTap: () {
                      HapticFeedback.lightImpact();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Ping sent to ${violation.employeeName}.',
                            style: AppTypography.body(
                                color: AppColors.gray50),
                          ),
                          behavior: SnackBarBehavior.floating,
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: AppSpacing.s3),
                Expanded(
                  child: _ActionButton(
                    icon: Icons.person_rounded,
                    label: 'View Profile',
                    color: AppColors.gray700,
                    isOutlined: true,
                    onTap: () {
                      HapticFeedback.lightImpact();
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 400.ms)
        .slideY(begin: 0.06, end: 0, duration: 400.ms,
            curve: Curves.easeOut);
  }
}

class _ActionButton extends ConsumerWidget {
  final IconData icon;
  final String label;
  final Color color;
  final bool isOutlined;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.isOutlined,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.s3,
          horizontal: AppSpacing.s3,
        ),
        decoration: BoxDecoration(
          color: isOutlined ? Colors.transparent : color,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border: Border.all(color: color.withValues(alpha: 0.5), width: 1.5),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 16, color: color),
            const SizedBox(width: AppSpacing.s2),
            Text(
              label,
              style: AppTypography.bodyMedium(color: color),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Violation Details Card
// ─────────────────────────────────────────────────────────────────────────────

class _ViolationDetailsCard extends ConsumerWidget {
  final ViolationModel violation;
  final bool isResolved;
  final bool isDark;

  const _ViolationDetailsCard({
    required this.violation,
    required this.isResolved,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s4, AppSpacing.s4, AppSpacing.s4, 0,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : AppColors.white,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border: Border.all(
            color: isDark ? AppColors.darkBorder : AppColors.gray200,
          ),
          boxShadow: AppTheme.shadowLow,
        ),
        padding: AppSpacing.cardPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.info_outline_rounded,
                  size: 18,
                  color: AppColors.primary600,
                ),
                const SizedBox(width: AppSpacing.s2),
                Text(
                  'Violation Details',
                  style: AppTypography.heading(
                    color: isDark ? AppColors.gray50 : AppColors.gray900,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.s4),

            _DetailRow(
              icon: Icons.category_rounded,
              label: 'Type',
              value: violation.type.label,
              valueColor: violation.type.color,
              isDark: isDark,
            ),
            _DetailDivider(isDark: isDark),
            _DetailRow(
              icon: Icons.hexagon_outlined,
              label: 'Geofence',
              value: violation.geofenceName,
              isDark: isDark,
            ),
            _DetailDivider(isDark: isDark),
            _DetailRow(
              icon: Icons.location_on_rounded,
              label: 'Site',
              value: violation.siteName,
              isDark: isDark,
            ),
            _DetailDivider(isDark: isDark),
            _DetailRow(
              icon: Icons.schedule_rounded,
              label: 'Time',
              value: violation.timestamp,
              isDark: isDark,
            ),
            _DetailDivider(isDark: isDark),
            _DetailRow(
              icon: Icons.timer_outlined,
              label: 'Duration Outside',
              value: violation.durationOutside,
              valueColor: violation.durationOutside == '—'
                  ? null
                  : AppColors.dangerRose,
              isDark: isDark,
            ),
            _DetailDivider(isDark: isDark),
            _DetailRow(
              icon: isResolved
                  ? Icons.check_circle_rounded
                  : Icons.radio_button_unchecked_rounded,
              label: 'Status',
              value: isResolved ? 'Resolved' : 'Active',
              valueColor: isResolved ? AppColors.success500 : AppColors.dangerRose,
              isDark: isDark,
            ),
          ],
        ),
      ),
    )
        .animate()
        .fadeIn(delay: 100.ms, duration: 400.ms)
        .slideY(begin: 0.06, end: 0, duration: 400.ms,
            curve: Curves.easeOut);
  }
}

class _DetailRow extends ConsumerWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;
  final bool isDark;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.s3),
      child: Row(
        children: [
          Icon(
            icon,
            size: 18,
            color: isDark ? AppColors.gray500 : AppColors.gray400,
          ),
          const SizedBox(width: AppSpacing.s3),
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: AppTypography.body(
                color: isDark ? AppColors.gray400 : AppColors.gray500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: AppTypography.bodyMedium(
                color: valueColor ??
                    (isDark ? AppColors.gray50 : AppColors.gray900),
              ),
              textAlign: TextAlign.end,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailDivider extends ConsumerWidget {
  final bool isDark;

  const _DetailDivider({required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Divider(
      height: 1,
      thickness: 1,
      color: isDark ? AppColors.darkBorder : AppColors.gray100,
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Notes Card
// ─────────────────────────────────────────────────────────────────────────────

class _NotesCard extends ConsumerWidget {
  final String notes;
  final bool isDark;

  const _NotesCard({required this.notes, required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s4, AppSpacing.s4, AppSpacing.s4, 0,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: isDark
              ? const Color(0xFF2A2208)
              : const Color(0xFFFFFBEB),
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border: Border.all(
            color: isDark
                ? AppColors.amber600.withValues(alpha: 0.4)
                : AppColors.amber400.withValues(alpha: 0.5),
          ),
          boxShadow: AppTheme.shadowLow,
        ),
        padding: AppSpacing.cardPadding,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              Icons.warning_amber_rounded,
              color: AppColors.amber500,
              size: 20,
            ),
            const SizedBox(width: AppSpacing.s3),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Notes',
                    style: AppTypography.bodyMedium(
                      color: isDark
                          ? AppColors.amber400
                          : AppColors.amber600,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.s2),
                  Text(
                    notes,
                    style: AppTypography.body(
                      color: isDark
                          ? const Color(0xFFFDE68A)
                          : const Color(0xFF92400E),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    )
        .animate()
        .fadeIn(delay: 150.ms, duration: 400.ms)
        .slideY(begin: 0.06, end: 0, duration: 400.ms,
            curve: Curves.easeOut);
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Geofence Map Preview
// ─────────────────────────────────────────────────────────────────────────────

class _GeofenceMapPreview extends ConsumerWidget {
  final bool isBreach;
  final bool isDark;

  const _GeofenceMapPreview({required this.isBreach, required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s4, AppSpacing.s4, AppSpacing.s4, 0,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : AppColors.white,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border: Border.all(
            color: isDark ? AppColors.darkBorder : AppColors.gray200,
          ),
          boxShadow: AppTheme.shadowLow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.s4,
                AppSpacing.s4,
                AppSpacing.s4,
                AppSpacing.s3,
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.map_outlined,
                    size: 18,
                    color: AppColors.primary600,
                  ),
                  const SizedBox(width: AppSpacing.s2),
                  Text(
                    'Geofence Map Preview',
                    style: AppTypography.heading(
                      color:
                          isDark ? AppColors.gray50 : AppColors.gray900,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.s2,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.info50,
                      borderRadius:
                          BorderRadius.circular(AppSpacing.radiusFull),
                      border: Border.all(color: AppColors.info400),
                    ),
                    child: Text(
                      'Mock',
                      style: AppTypography.caption(
                          color: AppColors.info600),
                    ),
                  ),
                ],
              ),
            ),
            ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(AppSpacing.radiusMd),
                bottomRight: Radius.circular(AppSpacing.radiusMd),
              ),
              child: SizedBox(
                height: 180,
                width: double.infinity,
                child: CustomPaint(
                  painter: _GeofenceMapPainter(
                    isBreach: isBreach,
                    isDark: isDark,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    )
        .animate()
        .fadeIn(delay: 200.ms, duration: 450.ms)
        .slideY(begin: 0.06, end: 0, duration: 400.ms,
            curve: Curves.easeOut);
  }
}

class _GeofenceMapPainter extends CustomPainter {
  final bool isBreach;
  final bool isDark;

  _GeofenceMapPainter({required this.isBreach, required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;

    // ── Background ──────────────────────────────────────────────────
    final bgPaint = Paint()
      ..color = isDark ? const Color(0xFF0D1B12) : const Color(0xFFE8F5E9);
    canvas.drawRect(Offset.zero & size, bgPaint);

    // ── Grid lines ──────────────────────────────────────────────────
    final gridPaint = Paint()
      ..color = (isDark ? AppColors.gray700 : AppColors.gray300)
          .withValues(alpha: 0.4)
      ..strokeWidth = 0.5;
    const spacing = 24.0;
    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // ── Geofence fill ───────────────────────────────────────────────
    const geofenceRadius = 62.0;
    final geofenceFillPaint = Paint()
      ..color = AppColors.primary600.withValues(alpha: 0.12);
    canvas.drawCircle(Offset(cx, cy), geofenceRadius, geofenceFillPaint);

    // Geofence glow
    final geofenceGlowPaint = Paint()
      ..color = AppColors.primary600.withValues(alpha: 0.15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
    canvas.drawCircle(
        Offset(cx, cy), geofenceRadius, geofenceGlowPaint);

    // Geofence border
    final geofenceBorderPaint = Paint()
      ..color = AppColors.primary600.withValues(alpha: 0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawCircle(
        Offset(cx, cy), geofenceRadius, geofenceBorderPaint);

    // Dashed outer ring
    final dashPaint = Paint()
      ..color = AppColors.primary600.withValues(alpha: 0.30)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    const dashRadius = geofenceRadius + 12;
    const totalDashes = 32;
    for (int i = 0; i < totalDashes; i++) {
      final startAngle = 2 * math.pi * i / totalDashes;
      final endAngle = 2 * math.pi * (i + 0.5) / totalDashes;
      canvas.drawArc(
        Rect.fromCircle(center: Offset(cx, cy), radius: dashRadius),
        startAngle,
        endAngle - startAngle,
        false,
        dashPaint,
      );
    }

    // ── Site center marker ──────────────────────────────────────────
    final centerDotPaint = Paint()..color = AppColors.primary600;
    canvas.drawCircle(Offset(cx, cy), 5, centerDotPaint);
    canvas.drawCircle(
      Offset(cx, cy),
      9,
      Paint()
        ..color = AppColors.primary600.withValues(alpha: 0.2)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );

    // ── Employee dot ────────────────────────────────────────────────
    final empColor =
        isBreach ? AppColors.dangerRose : AppColors.success500;
    final empDx = isBreach ? cx + geofenceRadius + 22 : cx - 16;
    final empDy = isBreach ? cy - 10 : cy + 8;

    // Employee glow
    canvas.drawCircle(
      Offset(empDx, empDy),
      16,
      Paint()
        ..color = empColor.withValues(alpha: 0.20)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
    );

    // Employee avatar circle
    canvas.drawCircle(
      Offset(empDx, empDy),
      11,
      Paint()..color = empColor.withValues(alpha: 0.2),
    );
    canvas.drawCircle(
      Offset(empDx, empDy),
      11,
      Paint()
        ..color = empColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
    canvas.drawCircle(Offset(empDx, empDy), 5, Paint()..color = empColor);

    // Dotted line from center to employee if breach
    if (isBreach) {
      final linePaint = Paint()
        ..color = AppColors.dangerRose.withValues(alpha: 0.6)
        ..strokeWidth = 1.5
        ..style = PaintingStyle.stroke;

      const dashLen = 5.0;
      const gapLen = 4.0;
      final dx = empDx - cx;
      final dy = empDy - cy;
      final dist = math.sqrt(dx * dx + dy * dy);
      final ux = dx / dist;
      final uy = dy / dist;
      double traveled = geofenceRadius;
      while (traveled < dist - 12) {
        final x1 = cx + ux * traveled;
        final y1 = cy + uy * traveled;
        final x2 = cx + ux * (traveled + dashLen).clamp(0, dist - 12);
        final y2 = cy + uy * (traveled + dashLen).clamp(0, dist - 12);
        canvas.drawLine(Offset(x1, y1), Offset(x2, y2), linePaint);
        traveled += dashLen + gapLen;
      }
    }

    // ── Labels ──────────────────────────────────────────────────────
    final siteLabel = TextSpan(
      text: 'Site',
      style: TextStyle(
        fontSize: 9,
        fontWeight: FontWeight.w700,
        color: AppColors.primary600,
        letterSpacing: 0.5,
      ),
    );
    final sitePainter = TextPainter(
      text: siteLabel,
      textDirection: TextDirection.ltr,
    )..layout();
    sitePainter.paint(canvas,
        Offset(cx - sitePainter.width / 2, cy + 14));

    final empLabel = TextSpan(
      text: isBreach ? 'Outside' : 'Inside',
      style: TextStyle(
        fontSize: 9,
        fontWeight: FontWeight.w700,
        color: empColor,
        letterSpacing: 0.4,
      ),
    );
    final empPainter = TextPainter(
      text: empLabel,
      textDirection: TextDirection.ltr,
    )..layout();
    empPainter.paint(
        canvas, Offset(empDx - empPainter.width / 2, empDy + 14));
  }

  @override
  bool shouldRepaint(_GeofenceMapPainter old) =>
      old.isBreach != isBreach || old.isDark != isDark;
}

// ─────────────────────────────────────────────────────────────────────────────
// Action Buttons
// ─────────────────────────────────────────────────────────────────────────────

class _ActionButtons extends ConsumerWidget {
  final bool isDark;
  final VoidCallback onMarkResolved;
  final VoidCallback onEscalate;

  const _ActionButtons({
    required this.isDark,
    required this.onMarkResolved,
    required this.onEscalate,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s4, AppSpacing.s4, AppSpacing.s4, 0,
      ),
      child: Column(
        children: [
          // Mark as Resolved (outlined, success)
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: onMarkResolved,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.success500,
                side: const BorderSide(color: AppColors.success500, width: 1.5),
                padding: AppSpacing.buttonPaddingLg,
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(AppSpacing.radiusMd),
                ),
                backgroundColor: AppColors.success50.withValues(alpha: 0.5),
              ),
              icon: const Icon(Icons.check_circle_outline_rounded, size: 20),
              label: Text(
                'Mark as Resolved',
                style: AppTypography.bodyMedium(
                    color: AppColors.success500),
              ),
            ),
          )
              .animate()
              .fadeIn(delay: 300.ms, duration: 350.ms)
              .slideY(begin: 0.1, end: 0, duration: 350.ms,
                  curve: Curves.easeOut),

          const SizedBox(height: AppSpacing.s3),

          // Escalate to Admin (filled, danger)
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onEscalate,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.danger500,
                foregroundColor: AppColors.white,
                elevation: 0,
                shadowColor: Colors.transparent,
                padding: AppSpacing.buttonPaddingLg,
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(AppSpacing.radiusMd),
                ),
              ),
              icon: const Icon(Icons.escalator_warning_rounded, size: 20),
              label: Text(
                'Escalate to Admin',
                style: AppTypography.bodyMedium(color: AppColors.white),
              ),
            ),
          )
              .animate()
              .fadeIn(delay: 380.ms, duration: 350.ms)
              .slideY(begin: 0.1, end: 0, duration: 350.ms,
                  curve: Curves.easeOut),
        ],
      ),
    );
  }
}
