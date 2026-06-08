import 'package:flutter/widgets.dart';

/// FieldTrack Spacing System
/// Base unit: 4px
abstract class AppSpacing {
  // ─── Scale ─────────────────────────────────────────────────────
  static const double s1 = 4.0;
  static const double s2 = 8.0;
  static const double s3 = 12.0;
  static const double s4 = 16.0;
  static const double s5 = 20.0;
  static const double s6 = 24.0;
  static const double s8 = 32.0;
  static const double s10 = 40.0;
  static const double s12 = 48.0;
  static const double s16 = 64.0;
  static const double s20 = 80.0;

  // ─── Border Radius ─────────────────────────────────────────────
  static const double radiusXs = 4.0;
  static const double radiusSm = 8.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
  static const double radiusXl = 20.0;
  static const double radius2xl = 24.0;
  static const double radiusFull = 9999.0;

  // ─── Component Padding ─────────────────────────────────────────

  // Cards
  static const cardPadding = EdgeInsets.symmetric(
    horizontal: 24.0,
    vertical: 20.0,
  );
  static const cardPaddingCompact = EdgeInsets.symmetric(
    horizontal: 16.0,
    vertical: 12.0,
  );

  // Buttons
  static const buttonPaddingLg = EdgeInsets.symmetric(
    horizontal: 28.0,
    vertical: 14.0,
  );
  static const buttonPaddingMd = EdgeInsets.symmetric(
    horizontal: 20.0,
    vertical: 10.0,
  );
  static const buttonPaddingSm = EdgeInsets.symmetric(
    horizontal: 16.0,
    vertical: 6.0,
  );

  // Inputs
  static const inputPadding = EdgeInsets.symmetric(
    horizontal: 16.0,
    vertical: 12.0,
  );

  // Status chip
  static const chipPaddingMd = EdgeInsets.symmetric(
    horizontal: 10.0,
    vertical: 4.0,
  );
  static const chipPaddingSm = EdgeInsets.symmetric(
    horizontal: 8.0,
    vertical: 2.0,
  );
  static const chipPaddingLg = EdgeInsets.symmetric(
    horizontal: 14.0,
    vertical: 6.0,
  );

  // Page content
  static const pagePaddingMobile = EdgeInsets.symmetric(
    horizontal: 16.0,
    vertical: 20.0,
  );
  static const pagePaddingWeb = EdgeInsets.symmetric(
    horizontal: 40.0,
    vertical: 32.0,
  );

  // List rows
  static const listRowPadding = EdgeInsets.symmetric(
    horizontal: 16.0,
    vertical: 14.0,
  );

  // Section header
  static const sectionHeaderPadding = EdgeInsets.only(
    bottom: 12.0,
  );

  // ─── Navigation ────────────────────────────────────────────────
  static const double bottomNavHeight = 72.0;
  static const double topBarHeight = 56.0;
  static const double sidebarWidth = 240.0;
  static const double sidebarCollapsedWidth = 72.0;

  // ─── Avatar Sizes ──────────────────────────────────────────────
  static const double avatarXs = 24.0;
  static const double avatarSm = 32.0;
  static const double avatarMd = 40.0;
  static const double avatarLg = 48.0;
  static const double avatarXl = 64.0;
  static const double avatar2xl = 96.0;

  // ─── Icon Sizes ────────────────────────────────────────────────
  static const double iconSm = 16.0;
  static const double iconMd = 20.0;
  static const double iconLg = 24.0;
  static const double iconXl = 32.0;

  // ─── Card Heights ──────────────────────────────────────────────
  static const double kpiCardHeight = 120.0;
  static const double heroCardHeight = 160.0;
  static const double listRowHeight = 72.0;

  // ─── Map ───────────────────────────────────────────────────────
  static const double mapWidgetHeight = 240.0;
  static const double mapFullScreenMinHeight = 400.0;
  static const double bottomSheetHandleWidth = 36.0;
  static const double bottomSheetHandleHeight = 4.0;
}
