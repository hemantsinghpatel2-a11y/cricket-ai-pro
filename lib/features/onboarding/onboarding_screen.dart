import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/l10n/app_strings.dart';
import '../../core/models/enums.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_theme.dart';

/// Screen 1: Onboarding & Player Profile Setup.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _nameCtrl = TextEditingController(text: 'Rohan Kulkarni');

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(appSettingsProvider);
    final notifier = ref.read(appSettingsProvider.notifier);
    final t = AppStrings(s.language);

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.primary.withValues(alpha: 0.45)),
                  ),
                  child: const Icon(Icons.sports_cricket, color: AppColors.primary, size: 28),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'CricketAI Pro',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                      ),
                      Text(
                        t.setupProfile,
                        style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
                      ),
                    ],
                  ),
                ),
                StatusPill(label: 'DUAL-AI', color: AppColors.secondary),
              ],
            ),
            const SizedBox(height: 20),

            ProCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Player Name', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _nameCtrl,
                    decoration: const InputDecoration(hintText: 'Enter full name'),
                    onChanged: (v) => notifier.update(s.copyWith(playerName: v.trim())),
                  ),
                  const SizedBox(height: 16),
                  const Text('Primary Role', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: PlayerRole.values
                        .map((role) => ChoiceChip(
                              label: Text(role.label),
                              selected: s.role == role,
                              onSelected: (_) => notifier.update(s.copyWith(role: role)),
                            ))
                        .toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            ProCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Handedness & Bowling Angle', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ...BattingHand.values.map((h) => ChoiceChip(
                            label: Text('Bat: ${h.label}'),
                            selected: s.battingHand == h,
                            onSelected: (_) => notifier.update(s.copyWith(battingHand: h)),
                          )),
                      ...BowlingArm.values.map((a) => ChoiceChip(
                            label: Text(a.label),
                            selected: s.bowlingArm == a,
                            onSelected: (_) => notifier.update(s.copyWith(bowlingArm: a)),
                          )),
                      ...BowlingAngle.values.map((ang) => ChoiceChip(
                            label: Text(ang.label),
                            selected: s.bowlingAngle == ang,
                            onSelected: (_) => notifier.update(s.copyWith(bowlingAngle: ang)),
                          )),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text('Body Mass (for ~5,000 N Landing Load Proxy)', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                  Row(
                    children: [
                      Expanded(
                        child: Slider(
                          min: 40,
                          max: 115,
                          value: s.bodyMassKg,
                          activeColor: AppColors.primary,
                          onChanged: (v) => notifier.update(s.copyWith(bodyMassKg: v)),
                        ),
                      ),
                      Text(
                        '${s.bodyMassKg.toStringAsFixed(0)} kg',
                        style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            ProCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Default Ball Type', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: BallType.values
                        .map((b) => ChoiceChip(
                              label: Text(b.label),
                              selected: s.ballType == b,
                              onSelected: (_) => notifier.setBallType(b),
                            ))
                        .toList(),
                  ),
                  const SizedBox(height: 16),
                  const Text('Language (UI + AI Voice Coach)', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: AppLanguage.values
                        .map((lang) => ChoiceChip(
                              label: Text(lang.label),
                              selected: s.language == lang,
                              onSelected: (_) => notifier.setLanguage(lang),
                            ))
                        .toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            ProCard(
              borderColor: s.privacyMode == PrivacyMode.ephemeral
                  ? AppColors.primary.withValues(alpha: 0.5)
                  : AppColors.secondary.withValues(alpha: 0.5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.shield_outlined, color: AppColors.primary, size: 18),
                      SizedBox(width: 6),
                      Text('Privacy Mode', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  RadioGroup<PrivacyMode>(
                    groupValue: s.privacyMode,
                    onChanged: (v) {
                      if (v != null) notifier.setPrivacy(v);
                    },
                    child: Column(
                      children: PrivacyMode.values
                          .map((m) => RadioListTile<PrivacyMode>(
                                value: m,
                                dense: true,
                                contentPadding: EdgeInsets.zero,
                                title: Text(m.label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                                subtitle: Text(m.description, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                                activeColor: AppColors.primary,
                              ))
                          .toList(),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: () {
                notifier.completeOnboarding();
                context.go('/home');
              },
              icon: const Icon(Icons.rocket_launch),
              label: Text(t.continueBtn),
            ),
          ],
        ),
      ),
    );
  }
}
