import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/app_colors.dart';
import '../constants/app_typography.dart';
import '../constants/app_spacing.dart';

/// FieldTrack Theme System
/// Light + Dark ThemeData definitions
class AppTheme {
  AppTheme._();

  // ─── Light Theme ───────────────────────────────────────────────
  static ThemeData get light => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: _lightColorScheme,
        textTheme: AppTypography.textTheme,
        scaffoldBackgroundColor: AppColors.gray50,
        cardTheme: _cardTheme(AppColors.white),
        elevatedButtonTheme: _elevatedButtonTheme,
        outlinedButtonTheme: _outlinedButtonTheme,
        textButtonTheme: _textButtonTheme,
        inputDecorationTheme: _inputDecorationTheme(isDark: false),
        bottomNavigationBarTheme: _bottomNavTheme(isDark: false),
        appBarTheme: _appBarTheme(isDark: false),
        chipTheme: _chipTheme(isDark: false),
        dividerTheme: const DividerThemeData(
          color: AppColors.gray200,
          thickness: 1,
          space: 0,
        ),
        iconTheme: const IconThemeData(
          color: AppColors.gray600,
          size: AppSpacing.iconLg,
        ),
        progressIndicatorTheme: const ProgressIndicatorThemeData(
          color: AppColors.primary600,
        ),
        switchTheme: _switchTheme,
        checkboxTheme: _checkboxTheme,
        radioTheme: _radioTheme,
        tabBarTheme: _tabBarTheme(isDark: false),
      );

  // ─── Dark Theme ────────────────────────────────────────────────
  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: _darkColorScheme,
        textTheme: AppTypography.textTheme,
        scaffoldBackgroundColor: AppColors.darkBg,
        cardTheme: _cardTheme(AppColors.darkSurface),
        elevatedButtonTheme: _elevatedButtonTheme,
        outlinedButtonTheme: _outlinedButtonTheme,
        textButtonTheme: _textButtonTheme,
        inputDecorationTheme: _inputDecorationTheme(isDark: true),
        bottomNavigationBarTheme: _bottomNavTheme(isDark: true),
        appBarTheme: _appBarTheme(isDark: true),
        chipTheme: _chipTheme(isDark: true),
        dividerTheme: const DividerThemeData(
          color: AppColors.darkBorder,
          thickness: 1,
          space: 0,
        ),
        iconTheme: const IconThemeData(
          color: AppColors.gray400,
          size: AppSpacing.iconLg,
        ),
        progressIndicatorTheme: const ProgressIndicatorThemeData(
          color: AppColors.primary500,
        ),
        switchTheme: _switchTheme,
        checkboxTheme: _checkboxTheme,
        radioTheme: _radioTheme,
        tabBarTheme: _tabBarTheme(isDark: true),
      );

  // ─── Color Schemes ─────────────────────────────────────────────
  static const ColorScheme _lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.primary600,
    onPrimary: AppColors.white,
    primaryContainer: AppColors.primary100,
    onPrimaryContainer: AppColors.primary900,
    secondary: AppColors.amber500,
    onSecondary: AppColors.white,
    secondaryContainer: AppColors.amber50,
    onSecondaryContainer: Color(0xFF92400E),
    tertiary: AppColors.teal500,
    onTertiary: AppColors.white,
    error: AppColors.danger500,
    onError: AppColors.white,
    errorContainer: AppColors.danger50,
    onErrorContainer: Color(0xFF991B1B),
    surface: AppColors.gray50,
    onSurface: AppColors.gray900,
    surfaceContainerLow: AppColors.white,
    surfaceContainerHighest: AppColors.gray100,
    outline: AppColors.gray200,
    outlineVariant: AppColors.gray300,
    shadow: Color(0x1A000000),
    scrim: Color(0x80000000),
    inverseSurface: AppColors.gray900,
    onInverseSurface: AppColors.gray50,
    inversePrimary: AppColors.primary400,
  );

  static const ColorScheme _darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: AppColors.primary500,
    onPrimary: AppColors.white,
    primaryContainer: AppColors.primary900,
    onPrimaryContainer: AppColors.primary200,
    secondary: AppColors.amber400,
    onSecondary: AppColors.gray900,
    secondaryContainer: Color(0xFF451A03),
    onSecondaryContainer: AppColors.amber400,
    tertiary: AppColors.teal400,
    onTertiary: AppColors.gray900,
    error: AppColors.danger400,
    onError: AppColors.gray900,
    errorContainer: Color(0xFF7F1D1D),
    onErrorContainer: AppColors.danger400,
    surface: AppColors.darkBg,
    onSurface: AppColors.gray50,
    surfaceContainerLow: AppColors.darkSurface,
    surfaceContainerHighest: AppColors.darkElevated,
    outline: AppColors.darkBorder,
    outlineVariant: AppColors.darkBorderStrong,
    shadow: Color(0x40000000),
    scrim: Color(0xA0000000),
    inverseSurface: AppColors.gray100,
    onInverseSurface: AppColors.gray900,
    inversePrimary: AppColors.primary600,
  );

  // ─── Card Theme ────────────────────────────────────────────────
  static CardThemeData _cardTheme(Color surfaceColor) => CardThemeData(
        color: surfaceColor,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          side: const BorderSide(color: AppColors.gray200, width: 1),
        ),
        margin: const EdgeInsets.symmetric(
          horizontal: 0,
          vertical: AppSpacing.s2,
        ),
        clipBehavior: Clip.antiAlias,
      );

  // ─── Button Themes ─────────────────────────────────────────────
  static final ElevatedButtonThemeData _elevatedButtonTheme =
      ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primary600,
      foregroundColor: AppColors.white,
      elevation: 0,
      shadowColor: Colors.transparent,
      padding: AppSpacing.buttonPaddingMd,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
      ),
      textStyle: AppTypography.label(),
    ).copyWith(
      elevation: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.hovered)) return 2;
        if (states.contains(WidgetState.pressed)) return 0;
        return 0;
      }),
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return AppColors.primary600.withValues(alpha: 0.45);
        }
        if (states.contains(WidgetState.pressed)) {
          return AppColors.primary700;
        }
        return AppColors.primary600;
      }),
    ),
  );

  static final OutlinedButtonThemeData _outlinedButtonTheme =
      OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: AppColors.primary600,
      side: const BorderSide(color: AppColors.primary600, width: 1.5),
      padding: AppSpacing.buttonPaddingMd,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
      ),
      textStyle: AppTypography.label(),
    ),
  );

  static final TextButtonThemeData _textButtonTheme = TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: AppColors.primary600,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s4,
        vertical: AppSpacing.s2,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
      ),
      textStyle: AppTypography.bodyMedium(),
    ),
  );

  // ─── Input Decoration ──────────────────────────────────────────
  static InputDecorationTheme _inputDecorationTheme({required bool isDark}) =>
      InputDecorationTheme(
        filled: true,
        fillColor: isDark ? AppColors.darkSurface : AppColors.white,
        contentPadding: AppSpacing.inputPadding,
        hintStyle: AppTypography.body(color: AppColors.gray400),
        labelStyle: AppTypography.bodySm(
          color: isDark ? AppColors.gray400 : AppColors.gray600,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          borderSide: BorderSide(
            color: isDark ? AppColors.darkBorder : AppColors.gray200,
            width: 1.5,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          borderSide: BorderSide(
            color: isDark ? AppColors.darkBorder : AppColors.gray200,
            width: 1.5,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          borderSide: const BorderSide(
            color: AppColors.primary600,
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          borderSide: const BorderSide(
            color: AppColors.danger500,
            width: 1.5,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          borderSide: const BorderSide(
            color: AppColors.danger500,
            width: 2,
          ),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          borderSide: BorderSide(
            color: isDark ? AppColors.darkBorder : AppColors.gray200,
            width: 1,
          ),
        ),
        errorStyle: AppTypography.caption(color: AppColors.danger500),
      );

  // ─── Bottom Nav ────────────────────────────────────────────────
  static BottomNavigationBarThemeData _bottomNavTheme({required bool isDark}) =>
      BottomNavigationBarThemeData(
        backgroundColor: isDark ? AppColors.darkSurface : AppColors.white,
        selectedItemColor: AppColors.primary600,
        unselectedItemColor: isDark ? AppColors.gray500 : AppColors.gray400,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: AppTypography.caption(),
        unselectedLabelStyle: AppTypography.caption(),
      );

  // ─── App Bar ───────────────────────────────────────────────────
  static AppBarTheme _appBarTheme({required bool isDark}) => AppBarTheme(
        backgroundColor: isDark ? AppColors.darkSurface : AppColors.white,
        foregroundColor: isDark ? AppColors.gray50 : AppColors.gray900,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: AppTypography.heading(
          color: isDark ? AppColors.gray50 : AppColors.gray900,
        ),
        systemOverlayStyle: isDark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
        shadowColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        shape: Border(
          bottom: BorderSide(
            color: isDark ? AppColors.darkBorder : AppColors.gray200,
            width: 1,
          ),
        ),
      );

  // ─── Chip Theme ────────────────────────────────────────────────
  static ChipThemeData _chipTheme({required bool isDark}) => ChipThemeData(
        backgroundColor: isDark ? AppColors.darkElevated : AppColors.gray100,
        labelStyle: AppTypography.label(
          color: isDark ? AppColors.gray300 : AppColors.gray700,
        ),
        padding: AppSpacing.chipPaddingSm,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
        ),
        side: BorderSide.none,
      );

  // ─── Switch ────────────────────────────────────────────────────
  static final SwitchThemeData _switchTheme = SwitchThemeData(
    thumbColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) return AppColors.white;
      return AppColors.gray400;
    }),
    trackColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) return AppColors.primary600;
      return AppColors.gray200;
    }),
  );

  // ─── Checkbox ──────────────────────────────────────────────────
  static final CheckboxThemeData _checkboxTheme = CheckboxThemeData(
    fillColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) return AppColors.primary600;
      return Colors.transparent;
    }),
    checkColor: WidgetStateProperty.all(AppColors.white),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppSpacing.radiusXs),
    ),
    side: const BorderSide(color: AppColors.gray300, width: 1.5),
  );

  // ─── Radio ─────────────────────────────────────────────────────
  static final RadioThemeData _radioTheme = RadioThemeData(
    fillColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) return AppColors.primary600;
      return AppColors.gray400;
    }),
  );

  // ─── Tab Bar ───────────────────────────────────────────────────
  static TabBarThemeData _tabBarTheme({required bool isDark}) => TabBarThemeData(
        labelColor: AppColors.primary600,
        unselectedLabelColor: isDark ? AppColors.gray400 : AppColors.gray500,
        labelStyle: AppTypography.bodyMedium(),
        unselectedLabelStyle: AppTypography.body(),
        indicator: const UnderlineTabIndicator(
          borderSide: BorderSide(color: AppColors.primary600, width: 2),
        ),
        dividerColor: Colors.transparent,
        overlayColor: WidgetStateProperty.all(Colors.transparent),
      );

  // ─── Elevation Shadows ─────────────────────────────────────────
  static List<BoxShadow> shadowLow = [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.08),
      offset: const Offset(0, 1),
      blurRadius: 3,
    ),
  ];

  static List<BoxShadow> shadowMedium = [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.10),
      offset: const Offset(0, 4),
      blurRadius: 12,
    ),
  ];

  static List<BoxShadow> shadowHigh = [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.12),
      offset: const Offset(0, 8),
      blurRadius: 24,
    ),
  ];

  static List<BoxShadow> shadowOverlay = [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.20),
      offset: const Offset(0, 20),
      blurRadius: 60,
    ),
  ];

  static List<BoxShadow> shadowPrimary = [
    BoxShadow(
      color: AppColors.primary600.withValues(alpha: 0.30),
      offset: const Offset(0, 8),
      blurRadius: 32,
    ),
  ];
}
