import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/academy/academy_settings_screen.dart';
import '../../features/analytics/analytics_hub_screen.dart';
import '../../features/bat_studio/bat_kinematics_studio_screen.dart';
import '../../features/calibration/ar_calibration_screen.dart';
import '../../features/capture/live_hud_screen.dart';
import '../../features/challenges/challenges_passport_screen.dart';
import '../../features/coach/ai_coach_screen.dart';
import '../../features/hardware/hardware_hub_screen.dart';
import '../../features/home/home_dashboard_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/pairing/multi_angle_pairing_screen.dart';
import '../../features/replay/replay_telestrator_screen.dart';
import '../l10n/app_strings.dart';
import '../providers/app_providers.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/home',
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (_, _) => const OnboardingScreen(),
      ),
      ShellRoute(
        builder: (_, state, child) => _MainNavShell(
          location: state.uri.path,
          child: child,
        ),
        routes: [
          GoRoute(
            path: '/home',
            builder: (_, _) => const HomeDashboardScreen(),
          ),
          GoRoute(
            path: '/analytics',
            builder: (_, _) => const AnalyticsHubScreen(),
          ),
          GoRoute(
            path: '/challenges',
            builder: (_, _) => const ChallengesPassportScreen(),
          ),
          GoRoute(
            path: '/coach',
            builder: (_, _) => const AiCoachScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/calibrate',
        builder: (_, _) => const ArCalibrationScreen(),
      ),
      GoRoute(
        path: '/live',
        builder: (_, _) => const LiveHudScreen(),
      ),
      GoRoute(
        path: '/pairing',
        builder: (_, _) => const MultiAnglePairingScreen(),
      ),
      GoRoute(
        path: '/replay',
        builder: (_, _) => const ReplayTelestratorScreen(),
      ),
      GoRoute(
        path: '/bat-studio',
        builder: (_, _) => const BatKinematicsStudioScreen(),
      ),
      GoRoute(
        path: '/hardware',
        builder: (_, _) => const HardwareHubScreen(),
      ),
      GoRoute(
        path: '/academy',
        builder: (_, _) => const AcademySettingsScreen(),
      ),
    ],
  );
});

class _MainNavShell extends ConsumerWidget {
  const _MainNavShell({required this.location, required this.child});
  final String location;
  final Widget child;

  int get _index => switch (location) {
        '/home' => 0,
        '/analytics' => 1,
        '/challenges' => 3,
        '/coach' => 4,
        _ => 0,
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(appSettingsProvider.select((s) => s.language));
    final t = AppStrings(lang);

    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (idx) {
          switch (idx) {
            case 0:
              context.go('/home');
            case 1:
              context.go('/analytics');
            case 2:
              context.push('/calibrate');
            case 3:
              context.go('/challenges');
            case 4:
              context.go('/coach');
          }
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.dashboard_outlined),
            selectedIcon: const Icon(Icons.dashboard),
            label: t.home,
          ),
          NavigationDestination(
            icon: const Icon(Icons.analytics_outlined),
            selectedIcon: const Icon(Icons.analytics),
            label: t.analytics,
          ),
          NavigationDestination(
            icon: const Icon(Icons.videocam_outlined),
            selectedIcon: const Icon(Icons.videocam),
            label: t.record,
          ),
          NavigationDestination(
            icon: const Icon(Icons.emoji_events_outlined),
            selectedIcon: const Icon(Icons.emoji_events),
            label: t.challenges,
          ),
          NavigationDestination(
            icon: const Icon(Icons.auto_awesome_outlined),
            selectedIcon: const Icon(Icons.auto_awesome),
            label: t.aiCoach,
          ),
        ],
      ),
    );
  }
}
