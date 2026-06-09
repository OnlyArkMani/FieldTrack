import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/models/employee_model.dart';
import '../presentation/providers/supervisor_provider.dart';

import '../../../shared/widgets/app_avatar.dart';

class GeofenceCreateScreen extends ConsumerStatefulWidget {
  final String? geofenceId;
  const GeofenceCreateScreen({super.key, this.geofenceId});

  @override
  ConsumerState<GeofenceCreateScreen> createState() => _GeofenceCreateScreenState();
}

class _GeofenceCreateScreenState extends ConsumerState<GeofenceCreateScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descController = TextEditingController();

  SiteModel? _selectedSite;
  GeofenceShape _shape = GeofenceShape.circle;
  double _radius = 200;
  bool _isActive = true;
  bool _isSaving = false;
  final Set<String> _assignedEmployeeIds = {};

  // Validation state
  bool _nameError = false;
  bool _siteError = false;

  bool get _isEditMode => widget.geofenceId != null;

  @override
  void initState() {
    super.initState();
    if (_isEditMode) {
      _loadExisting();
    }
  }

  void _loadExisting() {
    try {
      final geo = (ref.watch(geofencesProvider).valueOrNull ?? [])
          .firstWhere((g) => g.id == widget.geofenceId);
      _nameController.text = geo.name;
      _descController.text = geo.description;
      _shape = geo.shape;
      _radius = geo.radiusMeters;
      _isActive = geo.isActive;
      _assignedEmployeeIds.addAll(geo.assignedEmployeeIds);
      _selectedSite = <dynamic>[]
          .firstWhere((s) => s.id == geo.siteId, orElse: () => <dynamic>[].first);
    } catch (_) {}
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    super.dispose();
  }

  bool _validate() {
    setState(() {
      _nameError = _nameController.text.trim().isEmpty;
      _siteError = _selectedSite == null;
    });
    return !_nameError && !_siteError;
  }

  Future<void> _handleSave() async {
    if (!_validate()) return;
    setState(() => _isSaving = true);
    await Future.delayed(const Duration(milliseconds: 1400));
    if (!mounted) return;
    setState(() => _isSaving = false);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.gray50,
      appBar: AppBar(
        backgroundColor:
            isDark ? AppColors.darkSurface : AppColors.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_rounded,
              color: isDark ? AppColors.gray100 : AppColors.gray900),
          onPressed: () => context.pop(),
        ),
        title: Text(
          _isEditMode ? 'Edit Geofence' : 'New Geofence',
          style: AppTypography.heading(
              color: isDark ? AppColors.gray50 : AppColors.gray900),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.s4),
            child: _isActive
                ? _ActiveToggle(
                    isActive: _isActive,
                    onChanged: (v) => setState(() => _isActive = v),
                  )
                : _ActiveToggle(
                    isActive: _isActive,
                    onChanged: (v) => setState(() => _isActive = v),
                  ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // ── Map Preview ─────────────────────────────────
            SliverToBoxAdapter(
              child: _DynamicMapPreview(
                shape: _shape,
                radius: _radius,
                color: _selectedSite != null
                    ? AppColors.primary600
                    : AppColors.gray400,
                isDark: isDark,
                siteName: _selectedSite?.name,
              ).animate().fadeIn(duration: 300.ms),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding:
                    const EdgeInsets.all(AppSpacing.s4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Basic Info ──────────────────────────
                    _SectionHeader(
                        label: 'Basic Information', isDark: isDark),
                    const SizedBox(height: AppSpacing.s3),

                    // Name field
                    _FieldLabel(label: 'Geofence Name *', isDark: isDark),
                    const SizedBox(height: AppSpacing.s2),
                    TextField(
                      controller: _nameController,
                      onChanged: (_) {
                        if (_nameError) {
                          setState(() => _nameError = false);
                        }
                      },
                      style: AppTypography.body(
                          color: isDark
                              ? AppColors.gray50
                              : AppColors.gray900),
                      decoration: InputDecoration(
                        hintText: 'e.g. Site A Main Zone',
                        prefixIcon: Icon(Icons.fence_rounded,
                            size: 18,
                            color: isDark
                                ? AppColors.gray400
                                : AppColors.gray500),
                        errorText: _nameError
                            ? 'Name is required'
                            : null,
                        enabledBorder: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusSm),
                          borderSide: BorderSide(
                            color: _nameError
                                ? AppColors.dangerRose
                                : (isDark
                                    ? AppColors.darkBorder
                                    : AppColors.gray200),
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: AppSpacing.s4),

                    // Description field
                    _FieldLabel(label: 'Description', isDark: isDark),
                    const SizedBox(height: AppSpacing.s2),
                    TextField(
                      controller: _descController,
                      maxLines: 3,
                      style: AppTypography.body(
                          color: isDark
                              ? AppColors.gray50
                              : AppColors.gray900),
                      decoration: const InputDecoration(
                        hintText: 'Optional notes about this zone…',
                      ),
                    ),

                    const SizedBox(height: AppSpacing.s5),

                    // ── Site Association ────────────────────
                    _SectionHeader(
                        label: 'Site Association', isDark: isDark),
                    const SizedBox(height: AppSpacing.s3),

                    _FieldLabel(label: 'Associated Site *', isDark: isDark),
                    const SizedBox(height: AppSpacing.s2),

                    _SiteDropdown(
                      selected: _selectedSite,
                      hasError: _siteError,
                      isDark: isDark,
                      onChanged: (site) {
                        setState(() {
                          _selectedSite = site;
                          _siteError = false;
                        });
                      },
                    ),

                    if (_siteError) ...[
                      const SizedBox(height: AppSpacing.s1),
                      Text(
                        'Please select a site',
                        style: AppTypography.caption(
                            color: AppColors.dangerRose),
                      ),
                    ],

                    const SizedBox(height: AppSpacing.s5),

                    // ── Shape & Geometry ────────────────────
                    _SectionHeader(
                        label: 'Geofence Geometry', isDark: isDark),
                    const SizedBox(height: AppSpacing.s3),

                    _FieldLabel(label: 'Shape Type', isDark: isDark),
                    const SizedBox(height: AppSpacing.s2),

                    _ShapeSelector(
                      selected: _shape,
                      isDark: isDark,
                      onChanged: (s) => setState(() => _shape = s),
                    ),

                    const SizedBox(height: AppSpacing.s4),

                    _FieldLabel(
                      label:
                          'Radius — ${_radius.toInt()} metres',
                      isDark: isDark,
                    ),
                    const SizedBox(height: AppSpacing.s2),

                    _RadiusSlider(
                      value: _radius,
                      isDark: isDark,
                      onChanged: (v) =>
                          setState(() => _radius = v),
                    ),

                    const SizedBox(height: AppSpacing.s5),

                    // ── Employee Assignment ─────────────────
                    _SectionHeader(
                        label: 'Assign Employees', isDark: isDark),
                    const SizedBox(height: AppSpacing.s1),
                    Text(
                      'Select employees to monitor within this zone.',
                      style: AppTypography.body(
                          color: isDark
                              ? AppColors.gray400
                              : AppColors.gray500),
                    ),
                    const SizedBox(height: AppSpacing.s3),

                    _EmployeeAssignmentList(
                      assignedIds: _assignedEmployeeIds,
                      isDark: isDark,
                      onToggle: (id) => setState(() {
                        if (_assignedEmployeeIds.contains(id)) {
                          _assignedEmployeeIds.remove(id);
                        } else {
                          _assignedEmployeeIds.add(id);
                        }
                      }),
                    ),

                    const SizedBox(height: AppSpacing.s6),

                    // ── Save Button ─────────────────────────
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: FilledButton(
                        onPressed: _isSaving ? null : _handleSave,
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.primary600,
                          foregroundColor: AppColors.white,
                          disabledBackgroundColor:
                              AppColors.primary600.withValues(alpha: 0.5),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                                AppSpacing.radiusFull),
                          ),
                        ),
                        child: _isSaving
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation(
                                      AppColors.white),
                                ),
                              )
                            : Text(
                                _isEditMode
                                    ? 'Save Changes'
                                    : 'Create Geofence',
                                style: AppTypography.heading(
                                    color: AppColors.white),
                              ),
                      ),
                    ).animate(delay: 100.ms).fadeIn().slideY(
                        begin: 0.2, end: 0),

                    if (_isEditMode) ...[
                      const SizedBox(height: AppSpacing.s3),
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: OutlinedButton(
                          onPressed: () => context.pop(),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.dangerRose,
                            side: const BorderSide(
                                color: AppColors.dangerRose,
                                width: 1.5),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusFull),
                            ),
                          ),
                          child: Text(
                            'Delete Geofence',
                            style: AppTypography.heading(
                                color: AppColors.dangerRose),
                          ),
                        ),
                      ),
                    ],

                    const SizedBox(height: AppSpacing.s8),
                  ],
                ),
              ).animate(delay: 80.ms).fadeIn(duration: 350.ms),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Dynamic Map Preview ──────────────────────────────────────────────────────

class _DynamicMapPreview extends ConsumerWidget {
  final GeofenceShape shape;
  final double radius;
  final Color color;
  final bool isDark;
  final String? siteName;

  const _DynamicMapPreview({
    required this.shape,
    required this.radius,
    required this.color,
    required this.isDark,
    this.siteName,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      height: 180,
      width: double.infinity,
      color: isDark ? const Color(0xFF1E2535) : const Color(0xFFE8EDF5),
      child: CustomPaint(
        painter: _PreviewMapPainter(
          shape: shape,
          radius: radius,
          color: color,
          isDark: isDark,
        ),
        child: Stack(
          children: [
            // Radius label
            Positioned(
              bottom: 12,
              left: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.55),
                  borderRadius:
                      BorderRadius.circular(AppSpacing.radiusFull),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      shape == GeofenceShape.circle
                          ? Icons.circle_outlined
                          : Icons.pentagon_outlined,
                      size: 12,
                      color: AppColors.white,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      '${radius.toInt()} m · ${shape == GeofenceShape.circle ? 'Circle' : 'Polygon'}',
                      style:
                          AppTypography.caption(color: AppColors.white),
                    ),
                  ],
                ),
              ),
            ),
            // "Live preview" label
            Positioned(
              top: 12,
              right: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: AppColors.primary600.withValues(alpha: 0.85),
                  borderRadius:
                      BorderRadius.circular(AppSpacing.radiusFull),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: AppColors.white,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      'Live Preview',
                      style: AppTypography.caption(
                          color: AppColors.white),
                    ),
                  ],
                ),
              ),
            ),
            // Site label if selected
            if (siteName != null)
              Positioned(
                bottom: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.55),
                    borderRadius:
                        BorderRadius.circular(AppSpacing.radiusFull),
                  ),
                  child: Text(
                    siteName!.split(' — ').first,
                    style:
                        AppTypography.caption(color: AppColors.white),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _PreviewMapPainter extends CustomPainter {
  final GeofenceShape shape;
  final double radius;
  final Color color;
  final bool isDark;

  const _PreviewMapPainter({
    required this.shape,
    required this.radius,
    required this.color,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Grid
    final gridPaint = Paint()
      ..color = (isDark
              ? const Color(0xFF2A3245)
              : const Color(0xFFD4DBE8))
          .withValues(alpha: 0.8)
      ..strokeWidth = 1;
    for (double x = 0; x < size.width; x += 28) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += 28) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // Roads
    final roadPaint = Paint()
      ..color = isDark
          ? const Color(0xFF2E3D5C)
          : const Color(0xFFBCC6D8)
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(0, size.height * 0.4),
        Offset(size.width, size.height * 0.4), roadPaint);
    canvas.drawLine(Offset(size.width * 0.35, 0),
        Offset(size.width * 0.35, size.height), roadPaint);

    final center = Offset(size.width * 0.48, size.height * 0.52);

    // Scale radius to canvas: max radius 1000m maps to ~36% of canvas width
    final scaledRadius =
        (radius / 1000.0) * size.width * 0.38 + size.width * 0.06;
    final clampedRadius = scaledRadius.clamp(20.0, size.width * 0.42);

    final fillPaint = Paint()
      ..color = color.withValues(alpha: 0.18)
      ..style = PaintingStyle.fill;

    final strokePaint = Paint()
      ..color = color.withValues(alpha: 0.9)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    if (shape == GeofenceShape.circle) {
      canvas.drawCircle(center, clampedRadius, fillPaint);
      canvas.drawCircle(center, clampedRadius, strokePaint);
    } else {
      final path = _polygonPath(center, clampedRadius, 6);
      canvas.drawPath(path, fillPaint);
      canvas.drawPath(path, strokePaint);
    }

    // Dot marker
    canvas.drawCircle(center, 7, Paint()..color = color);
    canvas.drawCircle(center, 3.5, Paint()..color = AppColors.white);
  }

  Path _polygonPath(Offset center, double radius, int sides) {
    final path = Path();
    for (int i = 0; i < sides; i++) {
      final angle = (i * 2 * math.pi / sides) - math.pi / 2;
      final x = center.dx + radius * math.cos(angle);
      final y = center.dy + radius * math.sin(angle);
      i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
    }
    path.close();
    return path;
  }

  @override
  bool shouldRepaint(_PreviewMapPainter old) =>
      old.shape != shape ||
      old.radius != radius ||
      old.color != color ||
      old.isDark != isDark;
}

// ─── Shape Selector ───────────────────────────────────────────────────────────

class _ShapeSelector extends ConsumerWidget {
  final GeofenceShape selected;
  final bool isDark;
  final ValueChanged<GeofenceShape> onChanged;

  const _ShapeSelector({
    required this.selected,
    required this.isDark,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      children: [
        Expanded(
          child: _ShapeTile(
            shape: GeofenceShape.circle,
            icon: Icons.circle_outlined,
            label: 'Circle',
            subtitle: 'Radius-based',
            isSelected: selected == GeofenceShape.circle,
            isDark: isDark,
            onTap: () => onChanged(GeofenceShape.circle),
          ),
        ),
        const SizedBox(width: AppSpacing.s3),
        Expanded(
          child: _ShapeTile(
            shape: GeofenceShape.polygon,
            icon: Icons.pentagon_outlined,
            label: 'Polygon',
            subtitle: 'Custom shape',
            isSelected: selected == GeofenceShape.polygon,
            isDark: isDark,
            onTap: () => onChanged(GeofenceShape.polygon),
          ),
        ),
      ],
    );
  }
}

class _ShapeTile extends ConsumerWidget {
  final GeofenceShape shape;
  final IconData icon;
  final String label;
  final String subtitle;
  final bool isSelected;
  final bool isDark;
  final VoidCallback onTap;

  const _ShapeTile({
    required this.shape,
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.isSelected,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(AppSpacing.s4),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary600.withValues(alpha: 0.10)
              : (isDark ? AppColors.darkSurface : AppColors.white),
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border: Border.all(
            color: isSelected
                ? AppColors.primary600
                : (isDark ? AppColors.darkBorder : AppColors.gray200),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 28,
              color: isSelected
                  ? AppColors.primary600
                  : (isDark ? AppColors.gray400 : AppColors.gray500),
            ),
            const SizedBox(height: AppSpacing.s2),
            Text(
              label,
              style: AppTypography.bodyMedium(
                color: isSelected
                    ? AppColors.primary600
                    : (isDark ? AppColors.gray100 : AppColors.gray900),
              ),
            ),
            Text(
              subtitle,
              style: AppTypography.caption(
                color:
                    isDark ? AppColors.gray400 : AppColors.gray500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Radius Slider ────────────────────────────────────────────────────────────

class _RadiusSlider extends ConsumerWidget {
  final double value;
  final bool isDark;
  final ValueChanged<double> onChanged;

  const _RadiusSlider({
    required this.value,
    required this.isDark,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('50 m',
                style: AppTypography.caption(
                    color: isDark ? AppColors.gray400 : AppColors.gray500)),
            Text('2000 m',
                style: AppTypography.caption(
                    color: isDark ? AppColors.gray400 : AppColors.gray500)),
          ],
        ),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: AppColors.primary600,
            inactiveTrackColor: isDark
                ? AppColors.darkBorder
                : AppColors.gray200,
            thumbColor: AppColors.primary600,
            overlayColor: AppColors.primary600.withValues(alpha: 0.15),
            trackHeight: 4,
          ),
          child: Slider(
            value: value,
            min: 50,
            max: 2000,
            divisions: 39,
            onChanged: onChanged,
          ),
        ),
        // Preset buttons
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [100, 200, 500, 1000].map((v) {
            final isSelected = value.toInt() == v;
            return GestureDetector(
              onTap: () => onChanged(v.toDouble()),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primary600
                      : (isDark
                          ? AppColors.darkElevated
                          : AppColors.gray100),
                  borderRadius:
                      BorderRadius.circular(AppSpacing.radiusFull),
                ),
                child: Text(
                  '${v}m',
                  style: AppTypography.caption(
                    color: isSelected
                        ? AppColors.white
                        : (isDark
                            ? AppColors.gray300
                            : AppColors.gray600),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

// ─── Site Dropdown ────────────────────────────────────────────────────────────

class _SiteDropdown extends ConsumerStatefulWidget {
  final SiteModel? selected;
  final bool hasError;
  final bool isDark;
  final ValueChanged<SiteModel?> onChanged;

  const _SiteDropdown({
    required this.selected,
    required this.hasError,
    required this.isDark,
    required this.onChanged,
  });

  @override
  ConsumerState<_SiteDropdown> createState() => _SiteDropdownState();
}

class _SiteDropdownState extends ConsumerState<_SiteDropdown> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => setState(() => _open = !_open),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.s4, vertical: AppSpacing.s3),
            decoration: BoxDecoration(
              color: widget.isDark
                  ? AppColors.darkSurface
                  : AppColors.white,
              borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
              border: Border.all(
                color: widget.hasError
                    ? AppColors.dangerRose
                    : (_open
                        ? AppColors.primary600
                        : (widget.isDark
                            ? AppColors.darkBorder
                            : AppColors.gray200)),
                width: _open ? 2 : 1.5,
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.business_rounded,
                    size: 18,
                    color: widget.isDark
                        ? AppColors.gray400
                        : AppColors.gray500),
                const SizedBox(width: AppSpacing.s3),
                Expanded(
                  child: Text(
                    widget.selected?.name ?? 'Select a site…',
                    style: AppTypography.body(
                        color: widget.selected != null
                            ? (widget.isDark
                                ? AppColors.gray50
                                : AppColors.gray900)
                            : (widget.isDark
                                ? AppColors.gray500
                                : AppColors.gray400)),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Icon(
                  _open
                      ? Icons.keyboard_arrow_up_rounded
                      : Icons.keyboard_arrow_down_rounded,
                  size: 20,
                  color: widget.isDark
                      ? AppColors.gray400
                      : AppColors.gray500,
                ),
              ],
            ),
          ),
        ),
        if (_open)
          Container(
            margin: const EdgeInsets.only(top: 4),
            decoration: BoxDecoration(
              color: widget.isDark
                  ? AppColors.darkSurface
                  : AppColors.white,
              borderRadius:
                  BorderRadius.circular(AppSpacing.radiusSm),
              border: Border.all(
                  color: widget.isDark
                      ? AppColors.darkBorder
                      : AppColors.gray200),
              boxShadow: AppTheme.shadowMedium,
            ),
            child: Column(
              children: <dynamic>[].map((site) {
                final isSelected =
                    widget.selected?.id == site.id;
                return GestureDetector(
                  onTap: () {
                    widget.onChanged(site);
                    setState(() => _open = false);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.s4,
                        vertical: AppSpacing.s3),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primary600.withValues(alpha: 0.08)
                          : Colors.transparent,
                      border: Border(
                          bottom: BorderSide(
                        color: <dynamic>[].last.id != site.id
                            ? (widget.isDark
                                ? AppColors.darkBorder
                                : AppColors.gray100)
                            : Colors.transparent,
                      )),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.business_rounded,
                            size: 14,
                            color: isSelected
                                ? AppColors.primary600
                                : (widget.isDark
                                    ? AppColors.gray400
                                    : AppColors.gray500)),
                        const SizedBox(width: AppSpacing.s3),
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                site.name,
                                style: AppTypography.bodyMedium(
                                    color: isSelected
                                        ? AppColors.primary600
                                        : (widget.isDark
                                            ? AppColors.gray100
                                            : AppColors.gray900)),
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                site.type.label,
                                style: AppTypography.caption(
                                    color: widget.isDark
                                        ? AppColors.gray400
                                        : AppColors.gray500),
                              ),
                            ],
                          ),
                        ),
                        if (isSelected)
                          const Icon(Icons.check_rounded,
                              size: 16,
                              color: AppColors.primary600),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ).animate().fadeIn(duration: 150.ms).slideY(
              begin: -0.05, end: 0, duration: 150.ms),
      ],
    );
  }
}

// ─── Employee Assignment List ─────────────────────────────────────────────────

class _EmployeeAssignmentList extends ConsumerWidget {
  final Set<String> assignedIds;
  final bool isDark;
  final ValueChanged<String> onToggle;

  const _EmployeeAssignmentList({
    required this.assignedIds,
    required this.isDark,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allEmployees = [
      (ref.watch(employeeDetailsProvider('current')).valueOrNull ?? const EmployeeModel(id: '', name: '', role: '', team: '', avatarInitials: '', avatarColor: Color(0x00000000), status: EmployeeStatus.offline, lastSeen: '', attendancePercent: 0, hoursToday: 0, tasksCompleted: 0, checkInTime: '', isCheckedIn: false, batteryPercent: 0, gpsEnabled: false)),
      ...(ref.watch(teamMembersProvider('default-team')).valueOrNull ?? []),
    ];

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.white,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(
            color: isDark ? AppColors.darkBorder : AppColors.gray200),
      ),
      child: Column(
        children: allEmployees.asMap().entries.map((entry) {
          final emp = entry.value;
          final isLast = entry.key == allEmployees.length - 1;
          final isAssigned = assignedIds.contains(emp.id);

          return GestureDetector(
            onTap: () => onToggle(emp.id),
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.s4,
                  vertical: AppSpacing.s3),
              decoration: BoxDecoration(
                color: isAssigned
                    ? AppColors.primary600.withValues(alpha: 0.06)
                    : Colors.transparent,
                border: !isLast
                    ? Border(
                        bottom: BorderSide(
                          color: isDark
                              ? AppColors.darkBorder
                              : AppColors.gray100,
                        ),
                      )
                    : null,
                borderRadius: isLast
                    ? const BorderRadius.only(
                        bottomLeft: Radius.circular(AppSpacing.radiusMd),
                        bottomRight: Radius.circular(AppSpacing.radiusMd),
                      )
                    : entry.key == 0
                        ? const BorderRadius.only(
                            topLeft: Radius.circular(AppSpacing.radiusMd),
                            topRight: Radius.circular(AppSpacing.radiusMd),
                          )
                        : null,
              ),
              child: Row(
                children: [
                  AppAvatar(
                    initials: emp.avatarInitials,
                    color: emp.avatarColor,
                    size: AppSpacing.avatarSm,
                  ),
                  const SizedBox(width: AppSpacing.s3),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          emp.name,
                          style: AppTypography.bodyMedium(
                              color: isDark
                                  ? AppColors.gray100
                                  : AppColors.gray900),
                        ),
                        Text(
                          emp.role,
                          style: AppTypography.caption(
                              color: isDark
                                  ? AppColors.gray400
                                  : AppColors.gray500),
                        ),
                      ],
                    ),
                  ),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      color: isAssigned
                          ? AppColors.primary600
                          : Colors.transparent,
                      borderRadius:
                          BorderRadius.circular(AppSpacing.radiusXs),
                      border: Border.all(
                        color: isAssigned
                            ? AppColors.primary600
                            : (isDark
                                ? AppColors.darkBorderStrong
                                : AppColors.gray300),
                        width: 1.5,
                      ),
                    ),
                    child: isAssigned
                        ? const Icon(Icons.check_rounded,
                            size: 14, color: AppColors.white)
                        : null,
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ─── Active Toggle ────────────────────────────────────────────────────────────

class _ActiveToggle extends ConsumerWidget {
  final bool isActive;
  final ValueChanged<bool> onChanged;

  const _ActiveToggle({
    required this.isActive,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () => onChanged(!isActive),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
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
              width: 7,
              height: 7,
              decoration: BoxDecoration(
                color: isActive
                    ? AppColors.success500
                    : AppColors.gray400,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              isActive ? 'Active' : 'Inactive',
              style: AppTypography.caption(
                  color: isActive
                      ? AppColors.success600
                      : AppColors.gray500),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Helpers ─────────────────────────────────────────────────────────────────

class _SectionHeader extends ConsumerWidget {
  final String label;
  final bool isDark;

  const _SectionHeader({required this.label, required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      children: [
        Container(
          width: 3,
          height: 16,
          decoration: BoxDecoration(
            color: AppColors.primary600,
            borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
          ),
        ),
        const SizedBox(width: AppSpacing.s2),
        Text(
          label,
          style: AppTypography.heading(
              color: isDark ? AppColors.gray50 : AppColors.gray900),
        ),
      ],
    );
  }
}

class _FieldLabel extends ConsumerWidget {
  final String label;
  final bool isDark;

  const _FieldLabel({required this.label, required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Text(
      label,
      style: AppTypography.bodySm(
              color: isDark ? AppColors.gray300 : AppColors.gray700)
          .copyWith(fontWeight: FontWeight.w600),
    );
  }
}
