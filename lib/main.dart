import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock to portrait mode for mobile
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Configure system UI overlay style for splash
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
    ),
  );

  runApp(
    const ProviderScope(
      child: FieldTrackApp(),
    ),
  );
}

class FieldTrackApp extends ConsumerWidget {
  const FieldTrackApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      // ── App Identity ───────────────────────────────────────────
      title: 'FieldTrack',
      debugShowCheckedModeBanner: false,

      // ── Routing ────────────────────────────────────────────────
      routerConfig: router,

      // ── Theme ──────────────────────────────────────────────────
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,

      // ── Locale & Accessibility ─────────────────────────────────
      locale: const Locale('en', 'IN'),
      supportedLocales: const [
        Locale('en', 'IN'),
        Locale('en', 'US'),
      ],

      // ── Builder: global scaffold configuration ──────────────────
      builder: (context, child) {
        // Respect system text scale but cap for large fonts
        final mediaQuery = MediaQuery.of(context);
        final clampedTextScale = mediaQuery.textScaler.clamp(
          minScaleFactor: 0.85,
          maxScaleFactor: 1.20,
        );

        return MediaQuery(
          data: mediaQuery.copyWith(textScaler: clampedTextScale),
          child: child!,
        );
      },
    );
  }
}
