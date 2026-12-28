import 'dart:async';
import 'dart:ui';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

void main() {
  runZonedGuarded(
    () {
      WidgetsFlutterBinding.ensureInitialized();

      // Capture framework build/layout/paint errors without killing the app.
      FlutterError.onError = (FlutterErrorDetails details) {
        FlutterError.presentError(details);
        debugPrint('[CricketAIPro][FlutterError] ${details.exceptionAsString()}');
        debugPrint('${details.stack}');
      };

      // Capture uncaught async platform errors (e.g. plugin/JNI exceptions).
      PlatformDispatcher.instance.onError = (Object error, StackTrace stack) {
        debugPrint('[CricketAIPro][PlatformError] $error\n$stack');
        return true;
      };

      // Render a readable diagnostic card instead of a red/blank crash screen.
      ErrorWidget.builder = (FlutterErrorDetails details) {
        return SafeErrorScreen(
          title: 'Display Recovery Mode',
          error: details.exceptionAsString(),
          stackTrace: details.stack?.toString() ?? '',
        );
      };

      try {
        runApp(const ProviderScope(child: CricketAiProApp()));
      } catch (e, st) {
        runApp(
          SafeStartupErrorApp(
            error: e.toString(),
            stackTrace: st.toString(),
          ),
        );
      }
    },
    (Object error, StackTrace stack) {
      debugPrint('[CricketAIPro][ZoneError] $error\n$stack');
    },
  );
}

class CricketAiProApp extends ConsumerWidget {
  const CricketAiProApp({super.key, this.seedDatabase = false});

  /// Kept for backwards compatibility; database seeding and all hardware/ML
  /// plugins now initialize strictly lazily on demand to guarantee clean boot.
  final bool seedDatabase;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    return MaterialApp.router(
      title: 'CricketAI Pro',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      routerConfig: router,
    );
  }
}

/// Standalone MaterialApp wrapper shown if startup itself fails inside main().
class SafeStartupErrorApp extends StatelessWidget {
  const SafeStartupErrorApp({
    super.key,
    required this.error,
    required this.stackTrace,
  });

  final String error;
  final String stackTrace;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: SafeErrorScreen(
        title: 'Startup Recovery Mode',
        error: error,
        stackTrace: stackTrace,
      ),
    );
  }
}

/// Safe fallback diagnostic screen showing the exact error & stack trace
/// instead of crashing back to the Android home screen.
class SafeErrorScreen extends StatelessWidget {
  const SafeErrorScreen({
    super.key,
    required this.title,
    required this.error,
    required this.stackTrace,
  });

  final String title;
  final String error;
  final String stackTrace;

  @override
  Widget build(BuildContext context) {
    final fullText = '$title\n\n$error\n\n$stackTrace';
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.shield_outlined, color: AppColors.accent, size: 28),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'CricketAI Pro — Safe Mode',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.danger,
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: SingleChildScrollView(
                    child: SelectableText(
                      '$error\n\n${stackTrace.isEmpty ? "No stack trace available." : stackTrace}',
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 11,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: fullText));
                      },
                      icon: const Icon(Icons.copy, size: 16),
                      label: const Text('Copy Error Log'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        runApp(const ProviderScope(child: CricketAiProApp()));
                      },
                      icon: const Icon(Icons.refresh, size: 16),
                      label: const Text('Retry Launch'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
