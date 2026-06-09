import 'package:flutter/material.dart';

/// FieldTrack Design System — Color Tokens
/// Warm-biased neutrals + Indigo primary + semantic palette
abstract class AppColors {
  // ─── Brand / Primary (Lime Green) ──────────────────────────────
  static const Color primary50 = Color(0xFFF7FEE7);
  static const Color primary100 = Color(0xFFECFCCB);
  static const Color primary200 = Color(0xFFD9F99D);
  static const Color primary400 = Color(0xFFA3E635);
  static const Color primary500 = Color(0xFF84CC16);
  static const Color primary600 = Color(0xFF84CC16); // PRIMARY BRAND
  static const Color primary700 = Color(0xFF4D7C0F);
  static const Color primary800 = Color(0xFF3F6212);
  static const Color primary900 = Color(0xFF365314);

  // ─── Accent (Amber) ────────────────────────────────────────────
  static const Color amber50 = Color(0xFFFFFBEB);
  static const Color amber400 = Color(0xFFFBBF24);
  static const Color amber500 = Color(0xFFF59E0B); // PRIMARY CTA ACCENT
  static const Color amber600 = Color(0xFFD97706);

  // ─── Success (Emerald) ─────────────────────────────────────────
  static const Color success50 = Color(0xFFECFDF5);
  static const Color success400 = Color(0xFF34D399);
  static const Color success500 = Color(0xFF10B981); // SUCCESS
  static const Color success600 = Color(0xFF059669);
  static const Color success700 = Color(0xFF047857);

  // ─── Danger (Rose) ─────────────────────────────────────────────
  static const Color danger50 = Color(0xFFFEF2F2);
  static const Color danger400 = Color(0xFFF87171);
  static const Color danger500 = Color(0xFFEF4444); // DANGER
  static const Color danger600 = Color(0xFFDC2626);
  static const Color dangerRose = Color(0xFFF43F5E); // BREACH / CRITICAL

  // ─── Info (Blue) ───────────────────────────────────────────────
  static const Color info50 = Color(0xFFEFF6FF);
  static const Color info400 = Color(0xFF60A5FA);
  static const Color info500 = Color(0xFF3B82F6); // INFO / GPS
  static const Color info600 = Color(0xFF2563EB);

  // ─── Warning (matches amber) ────────────────────────────────────
  static const Color warning50 = Color(0xFFFFFBEB);
  static const Color warning400 = Color(0xFFFBBF24);
  static const Color warning500 = Color(0xFFF59E0B);

  // ─── Violet ────────────────────────────────────────────────────
  static const Color violet400 = Color(0xFFA78BFA);
  static const Color violet500 = Color(0xFF8B5CF6); // GPS DISABLED
  static const Color violet50 = Color(0xFFF5F3FF);

  // ─── Sky / GPS ─────────────────────────────────────────────────
  static const Color sky400 = Color(0xFF38BDF8);
  static const Color sky500 = Color(0xFF0EA5E9);

  // ─── Teal / Route ──────────────────────────────────────────────
  static const Color teal400 = Color(0xFF2DD4BF);
  static const Color teal500 = Color(0xFF14B8A6); // ROUTE LINES

  // ─── Neutral (Warm Stone) ──────────────────────────────────────
  static const Color white = Color(0xFFFFFFFF);
  static const Color gray50 = Color(0xFFF5F7EC);  // APP BACKGROUND
  static const Color gray100 = Color(0xFFF5F5F4);
  static const Color gray200 = Color(0xFFE7E5E4);
  static const Color gray300 = Color(0xFFD6D3D1);
  static const Color gray400 = Color(0xFFA8A29E);
  static const Color gray500 = Color(0xFF78716C);
  static const Color gray600 = Color(0xFF57534E);
  static const Color gray700 = Color(0xFF44403C);
  static const Color gray800 = Color(0xFF292524);
  static const Color gray900 = Color(0xFF1C1917); // PRIMARY TEXT

  // ─── Dark Mode Surfaces ────────────────────────────────────────
  static const Color darkBg = Color(0xFF0F0F11);
  static const Color darkSurface = Color(0xFF1A1A1F);
  static const Color darkElevated = Color(0xFF222228);
  static const Color darkBorder = Color(0xFF2E2E35);
  static const Color darkBorderStrong = Color(0xFF3D3D46);

  // ─── Semantic Shortcuts ────────────────────────────────────────
  static const Color active = success500;
  static const Color idle = amber500;
  static const Color offline = gray400;
  static const Color gpsDisabled = violet500;
  static const Color lowBattery = dangerRose;
  static const Color insideZone = success500;
  static const Color outsideZone = danger500;
  static const Color onRoute = info500;
  static const Color breach = dangerRose;

  // ─── Status Color Map ──────────────────────────────────────────
  static Map<EmployeeStatus, _StatusColors> statusColorMap = {
    EmployeeStatus.active: _StatusColors(
      dot: success500,
      background: success50,
      text: success700,
      border: success400,
    ),
    EmployeeStatus.idle: _StatusColors(
      dot: amber500,
      background: amber50,
      text: const Color(0xFF92400E),
      border: amber400,
    ),
    EmployeeStatus.offline: _StatusColors(
      dot: gray400,
      background: gray100,
      text: gray700,
      border: gray300,
    ),
    EmployeeStatus.gpsDisabled: _StatusColors(
      dot: violet500,
      background: violet50,
      text: const Color(0xFF5B21B6),
      border: violet400,
    ),
    EmployeeStatus.lowBattery: _StatusColors(
      dot: dangerRose,
      background: danger50,
      text: const Color(0xFF9F1239),
      border: danger400,
    ),
    EmployeeStatus.insideZone: _StatusColors(
      dot: success500,
      background: success50,
      text: success700,
      border: success400,
    ),
    EmployeeStatus.outsideZone: _StatusColors(
      dot: danger500,
      background: danger50,
      text: const Color(0xFF991B1B),
      border: danger400,
    ),
    EmployeeStatus.onBreak: _StatusColors(
      dot: amber500,
      background: amber50,
      text: const Color(0xFF92400E),
      border: amber400,
    ),
    EmployeeStatus.onRoute: _StatusColors(
      dot: info500,
      background: info50,
      text: const Color(0xFF1E40AF),
      border: info400,
    ),
    EmployeeStatus.checkedOut: _StatusColors(
      dot: gray500,
      background: gray100,
      text: gray700,
      border: gray300,
    ),
    EmployeeStatus.late: _StatusColors(
      dot: dangerRose,
      background: danger50,
      text: const Color(0xFF9F1239),
      border: danger400,
    ),
    EmployeeStatus.breach: _StatusColors(
      dot: dangerRose,
      background: danger50,
      text: const Color(0xFF9F1239),
      border: danger400,
    ),
  };

  static _StatusColors getStatusColors(EmployeeStatus status) {
    return statusColorMap[status] ??
        _StatusColors(
          dot: gray400,
          background: gray100,
          text: gray700,
          border: gray300,
        );
  }
}

enum EmployeeStatus {
  active,
  idle,
  offline,
  gpsDisabled,
  lowBattery,
  insideZone,
  outsideZone,
  onBreak,
  onRoute,
  checkedOut,
  late,
  breach,
}

extension EmployeeStatusExtension on EmployeeStatus {
  String get label {
    switch (this) {
      case EmployeeStatus.active:
        return 'Active';
      case EmployeeStatus.idle:
        return 'Idle';
      case EmployeeStatus.offline:
        return 'Offline';
      case EmployeeStatus.gpsDisabled:
        return 'GPS Disabled';
      case EmployeeStatus.lowBattery:
        return 'Low Battery';
      case EmployeeStatus.insideZone:
        return 'Inside Zone';
      case EmployeeStatus.outsideZone:
        return 'Outside Zone';
      case EmployeeStatus.onBreak:
        return 'On Break';
      case EmployeeStatus.onRoute:
        return 'On Route';
      case EmployeeStatus.checkedOut:
        return 'Checked Out';
      case EmployeeStatus.late:
        return 'Late';
      case EmployeeStatus.breach:
        return 'Breach';
    }
  }

  bool get isPulsing =>
      this == EmployeeStatus.active || this == EmployeeStatus.onRoute;
}

class _StatusColors {
  final Color dot;
  final Color background;
  final Color text;
  final Color border;

  const _StatusColors({
    required this.dot,
    required this.background,
    required this.text,
    required this.border,
  });
}
