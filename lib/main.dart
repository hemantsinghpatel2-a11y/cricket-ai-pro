import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/database/demo_data.dart';
import 'core/providers/app_providers.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: CricketAiProApp()));
}

class CricketAiProApp extends ConsumerStatefulWidget {
  const CricketAiProApp({super.key, this.seedDatabase = true});

  final bool seedDatabase;

  @override
  ConsumerState<CricketAiProApp> createState() => _CricketAiProAppState();
}

class _CricketAiProAppState extends ConsumerState<CricketAiProApp> {
  @override
  void initState() {
    super.initState();
    if (widget.seedDatabase) {
      // Seed local Drift SQLite database asynchronously without blocking first frame.
      Future.microtask(() async {
        try {
          final db = ref.read(appDatabaseProvider);
          await DemoDataSeeder.seedIfEmpty(db);
        } catch (e) {
          debugPrint('[CricketAIPro] DB seed skipped: $e');
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(appRouterProvider);
    return MaterialApp.router(
      title: 'CricketAI Pro',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      routerConfig: router,
    );
  }
}
