import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers/app_providers.dart';
import '../../core/services/academy_api_contract.dart';
import '../../core/theme/app_theme.dart';

/// Screen 11: 6 Legend Skill Challenges, Digital Passport & Leaderboard —
/// zero random/simulated ball hits or fake leaderboard entries.
class ChallengesPassportScreen extends ConsumerWidget {
  const ChallengesPassportScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(appSettingsProvider);
    final deliveries = ref.watch(deliveriesProvider);
    final speedSamples = deliveries
        .where((d) => d.hasMeasuredBallSpeed && d.ballFlight.speedKph > 0)
        .map((d) => d.ballFlight.speedKph)
        .toList();
    final peak = speedSamples.isEmpty
        ? null
        : speedSamples.reduce((a, b) => a > b ? a : b);

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Skills, Passport & Rivalry'),
          bottom: const TabBar(
            indicatorColor: AppColors.primary,
            labelColor: AppColors.primary,
            unselectedLabelColor: AppColors.textSecondary,
            tabs: [
              Tab(text: '6 Legend Skills'),
              Tab(text: 'Digital Passport'),
              Tab(text: 'Leaderboard'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // 6 Legend Skill Challenges (starts at 0/6 — requires real tracked deliveries)
            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ...LegendChallenge.all.map((ch) {
                  final accent = Color(ch.accentHex);
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: ProCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(ch.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                              ),
                              StatusPill(
                                label: '0 / ${ch.targetHits}',
                                color: accent,
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text('${ch.legend} • ${ch.targetZoneLabel}', style: TextStyle(fontSize: 11.5, color: accent)),
                          const SizedBox(height: 4),
                          Text(ch.description, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                          const SizedBox(height: 8),
                          Align(
                            alignment: Alignment.centerRight,
                            child: OutlinedButton.icon(
                              onPressed: () => context.push('/live'),
                              icon: const Icon(Icons.videocam, size: 15),
                              label: const Text('Record Challenge'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),

            // Digital Passport (real recorded metrics only)
            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ProCard(
                  borderColor: AppColors.primary.withValues(alpha: 0.5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const CircleAvatar(
                            radius: 26,
                            backgroundColor: AppColors.surfaceElevated,
                            child: Icon(Icons.person, color: AppColors.primary, size: 28),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(s.playerName, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                                Text('${s.role.label} • ${s.battingHand.label} • ${s.bowlingArm.label}', style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                              ],
                            ),
                          ),
                          StatusPill(
                            label: deliveries.isEmpty ? 'NO DATA' : 'LOCAL',
                            color: deliveries.isEmpty ? AppColors.textMuted : AppColors.primary,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _passStat('Clips', '${deliveries.length}'),
                          _passStat('Peak Pace', peak != null ? '${peak.toStringAsFixed(1)} kph' : '—'),
                          _passStat('Pose Sets', '${deliveries.where((d) => d.hasMeasuredPose).length}'),
                          _passStat('Bat Swings', '${deliveries.where((d) => d.hasMeasuredBat).length}'),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // Leaderboard (honest offline empty state — no fake players)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'No synced club leaderboard yet.\nConnect to an academy server to compare verified sessions.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _passStat(String label, String value) => Column(
        children: [
          Text(value, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13.5, color: AppColors.primary)),
          Text(label, style: const TextStyle(fontSize: 10, color: AppColors.textMuted)),
        ],
      );
}
