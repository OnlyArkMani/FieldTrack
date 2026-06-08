import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// FieldTrack Typography System
/// Primary: Inter (Google Fonts)
abstract class AppTypography {
  // ─── Font Family ───────────────────────────────────────────────
  static String get fontFamily => GoogleFonts.inter().fontFamily!;

  // ─── Base Text Styles ──────────────────────────────────────────

  /// 48px / 800 — Hero numbers, big metrics
  static TextStyle displayXl({Color? color}) => GoogleFonts.inter(
        fontSize: 48,
        fontWeight: FontWeight.w800,
        height: 1.17,
        letterSpacing: -0.03 * 48,
        color: color,
      );

  /// 36px / 700 — Dashboard hero stats
  static TextStyle displayLg({Color? color}) => GoogleFonts.inter(
        fontSize: 36,
        fontWeight: FontWeight.w700,
        height: 1.22,
        letterSpacing: -0.02 * 36,
        color: color,
      );

  /// 28px / 700 — Page titles
  static TextStyle display({Color? color}) => GoogleFonts.inter(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        height: 1.29,
        letterSpacing: -0.02 * 28,
        color: color,
      );

  /// 22px / 600 — Section headers
  static TextStyle headingXl({Color? color}) => GoogleFonts.inter(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        height: 1.36,
        letterSpacing: -0.01 * 22,
        color: color,
      );

  /// 18px / 600 — Card titles
  static TextStyle headingLg({Color? color}) => GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        height: 1.44,
        letterSpacing: -0.01 * 18,
        color: color,
      );

  /// 16px / 600 — Sub-section labels
  static TextStyle heading({Color? color}) => GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.5,
        letterSpacing: 0,
        color: color,
      );

  /// 16px / 400 — Primary body text
  static TextStyle bodyLg({Color? color}) => GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.5,
        letterSpacing: 0,
        color: color,
      );

  /// 14px / 400 — Standard body
  static TextStyle body({Color? color}) => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.57,
        letterSpacing: 0,
        color: color,
      );

  /// 14px / 500 — Medium body
  static TextStyle bodyMedium({Color? color}) => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        height: 1.57,
        letterSpacing: 0,
        color: color,
      );

  /// 13px / 400 — Dense lists, tables
  static TextStyle bodySm({Color? color}) => GoogleFonts.inter(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        height: 1.54,
        letterSpacing: 0,
        color: color,
      );

  /// 12px / 600 — Labels, uppercase tags
  static TextStyle label({Color? color}) => GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        height: 1.33,
        letterSpacing: 0.04 * 12,
        color: color,
      );

  /// 11px / 600 — All-caps labels
  static TextStyle labelCaps({Color? color}) => GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        height: 1.45,
        letterSpacing: 0.08 * 11,
        color: color,
      );

  /// 11px / 500 — Timestamps, metadata
  static TextStyle caption({Color? color}) => GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        height: 1.45,
        letterSpacing: 0.02 * 11,
        color: color,
      );

  /// 13px / 400 — Mono (IDs, coordinates)
  static TextStyle mono({Color? color}) => TextStyle(
        fontFamily: 'monospace',
        fontSize: 13,
        fontWeight: FontWeight.w400,
        height: 1.54,
        letterSpacing: 0,
        color: color,
      );

  // ─── Convenience Named Styles ──────────────────────────────────

  static TextStyle get metricHero => displayXl();
  static TextStyle get pageTitle => display();
  static TextStyle get cardTitle => headingLg();
  static TextStyle get sectionTitle => headingXl();

  // ─── TextTheme for MaterialApp ─────────────────────────────────
  static TextTheme get textTheme => GoogleFonts.interTextTheme().copyWith(
        displayLarge: displayXl(),
        displayMedium: displayLg(),
        displaySmall: display(),
        headlineLarge: headingXl(),
        headlineMedium: headingLg(),
        headlineSmall: heading(),
        titleLarge: heading(),
        titleMedium: bodyMedium(),
        titleSmall: bodySm(),
        bodyLarge: bodyLg(),
        bodyMedium: body(),
        bodySmall: bodySm(),
        labelLarge: label(),
        labelMedium: caption(),
        labelSmall: caption(),
      );
}
