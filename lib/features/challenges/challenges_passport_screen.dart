import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers/app_providers.dart';
import '../../core/services/academy_api_contract.dart';
import '../../core/theme/app_theme.dart';

/// Screen 11: 6 Legend Skill Challenges, Digital Passport & Rivalry Leaderboards.
class ChallengesPassportScreen extends ConsumerStatefulWidget {
  const ChallengesPassportScreen({super.key});

  @override
  ConsumerState<ChallengesPassportScreen> createState() =>
      _ChallengesPassportScreenState();
}

class _ChallengesPassportScreenState
    extends ConsumerState<ChallengesPassportScreen> {
  final Map<String, int> _streaks = {
    'mcgrath_metronome': 5,
    'malinga_blockhole': 6,
    'ambrose_corridor': 2,
    'murali_offbreak': 3,
    'kumble_flipper': 1,
    'warne_century': 0,
  };
  final _rng = math.Random();
  String? _lastAttemptMsg;

  void _attemptSkill(LegendChallenge ch) {
    final errCm = (_rng.nextDouble() * ch.toleranceCm * 1.15);
    final hit = errCm <= ch.toleranceCm;
    setState(() {
      if (hit) {
        final next = (_streaks[ch.id] ?? 0) + 1;
        _streaks[ch.id] = next.clamp(0, ch.targetHits);
        _lastAttemptMsg =
            'HIT! ${ch.name}: ${errCm.toStringAsFixed(1)} cm error (≤ ${ch.toleranceCm} cm). Streak: ${_streaks[ch.id]}/${ch.targetHits}';
      } else {
        _streaks[ch.id] = 0;
        _lastAttemptMsg =
            'MISS (${errCm.toStringAsFixed(1)} cm off target). Streak reset for ${ch.name}.';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(appSettingsProvider);
    final deliveries = ref.watch(deliveriesProvider);
    final peak = deliveries.isEmpty
        ? 0.0
        : deliveries.map((d) => d.ballFlight.speedKph).reduce((a, b) => a > b ? a : b);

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
            // 6 Legend Skill Challenges
            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (_lastAttemptMsg != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: ProCard(
                      borderColor: AppColors.secondary,
                      child: Text(_lastAttemptMsg!, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                    ),
                  ),
                ...LegendChallenge.all.map((ch) {
                  final streak = _streaks[ch.id] ?? 0;
                  final passed = streak >= ch.targetHits;
                  final accent = Color(ch.accentHex);
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: ProCard(
                      borderColor: passed ? accent : null,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(ch.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                              ),
                              StatusPill(
                                label: passed ? 'MASTERED' : '$streak / ${ch.targetHits}',
                                color: passed ? AppColors.primary : accent,
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text('${ch.legend} • ${ch.targetZoneLabel}', style: TextStyle(fontSize: 11.5, color: accent)),
                          const SizedBox(height: 4),
                          Text(ch.description, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                          const SizedBox(height: 8),
                          LinearProgressIndicator(
                            value: streak / ch.targetHits,
                            backgroundColor: AppColors.surfaceElevated,
                            valueColor: AlwaysStoppedAnimation(accent),
                          ),
                          const SizedBox(height: 8),
                          Align(
                            alignment: Alignment.centerRight,
                            child: OutlinedButton.icon(
                              onPressed: () => _attemptSkill(ch),
                              icon: const Icon(Icons.my_location, size: 15),
                              label: const Text('Log AI-Judged Ball'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),

            // Digital Passport Scouting Showcase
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
                          const StatusPill(label: 'VERIFIED', color: AppColors.primary, icon: Icons.verified),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _passStat('Peak Pace', '${peak.toStringAsFixed(1)} kph'),
                          _passStat('Zone Acc.', '78%'),
                          _passStat('Middling', '82%'),
                          _passStat('Biomech', '87/100'),
                        ],
                      ),
                      const SizedBox(height: 14),
                      const Text(
                        'Shareable URL: https://cricketai.pro/passport/rohan-kulkarni',
                        style: TextStyle(fontSize: 11, color: AppColors.secondary),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // Rivalry Leaderboards
            ListView(
              padding: const EdgeInsets.all(16),
              children: const [
                _LeaderRow(rank: 1, name: 'Arjun Mehta', score: '942 pts', tag: '138.4 kph'),
                _LeaderRow(rank: 2, name: 'Rohan Kulkarni (You)', score: '896 pts', tag: '135.2 kph', highlight: true),
                _LeaderRow(rank: 3, name: 'Vikram Singh', score: '874 pts', tag: '133.9 kph'),
                _LeaderRow(rank: 4, name: 'Kabir Rao', score: '841 pts', tag: '89% eff'),
                _LeaderRow(rank: 5, name: 'Dev Patel', score: '818 pts', tag: '6/6 Yorker'),
              ],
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

class _LeaderRow extends StatelessWidget {
  const _LeaderRow({
    required this.rank,
    required this.name,
    required this.score,
    required this.tag,
    this.highlight = false,
  });

  final int rank;
  final String name;
  final String score;
  final String tag;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: ProCard(
        borderColor: highlight ? AppColors.primary : null,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            Text('#$rank', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15, color: highlight ? AppColors.primary : AppColors.textMuted)),
            const SizedBox(width: 12),
            Expanded(child: Text(name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13))),
            StatusPill(label: tag, color: AppColors.secondary),
            const SizedBox(width: 8),
            Text(score, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12.5)),
          ],
        ),
      ),
    );
  }
}
