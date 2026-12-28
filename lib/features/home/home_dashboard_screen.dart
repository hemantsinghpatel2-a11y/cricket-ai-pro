import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/l10n/app_strings.dart';
import '../../core/models/enums.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_theme.dart';

/// Screen 2: Home Command Dashboard.
class HomeDashboardScreen extends ConsumerWidget {
  const HomeDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(appSettingsProvider);
    final deliveries = ref.watch(deliveriesProvider);
    final t = AppStrings(s.language);

    final peakSpeed = deliveries.isEmpty
        ? 0.0
        : deliveries
            .map((d) => d.ballFlight.speedKph)
            .reduce((a, b) => a > b ? a : b);
    final avgEff = deliveries.isEmpty
        ? 0.0
        : deliveries
                .map((d) => d.batKinematics.efficiencyPct)
                .reduce((a, b) => a + b) /
            deliveries.length;
    final alerts = deliveries.expand((d) => d.alerts).toList();
    final ballsToday = 34;
    const weeklyCap = 180;
    final weeklyDone = 128;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t.dashboardTitle),
            Text(
              '${s.playerName} • ${s.role.label} • ${s.ballType.label}',
              style: const TextStyle(fontSize: 11, color: AppColors.textSecondary, fontWeight: FontWeight.w500),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Hardware Hub',
            onPressed: () => context.push('/hardware'),
            icon: const Icon(Icons.watch_outlined, color: AppColors.secondary),
          ),
          IconButton(
            tooltip: 'Settings & Academy',
            onPressed: () => context.push('/academy'),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          // Top status chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                StatusPill(
                  label: t.offlineModeBadge,
                  color: AppColors.primary,
                  icon: Icons.bolt,
                ),
                const SizedBox(width: 8),
                StatusPill(
                  label: s.privacyMode == PrivacyMode.ephemeral
                      ? 'RAM-Only Privacy'
                      : 'Cloud Sync Active',
                  color: AppColors.secondary,
                  icon: Icons.shield_outlined,
                ),
                const SizedBox(width: 8),
                StatusPill(
                  label: '${s.streakCount} ${t.streakLabel}',
                  color: AppColors.accent,
                  icon: Icons.local_fire_department,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Workload Ring + Peak Telemetry Card
          ProCard(
            child: Row(
              children: [
                SizedBox(
                  width: 92,
                  height: 92,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CircularProgressIndicator(
                        value: weeklyDone / weeklyCap,
                        strokeWidth: 9,
                        backgroundColor: AppColors.surfaceElevated,
                        valueColor: const AlwaysStoppedAnimation(AppColors.primary),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '$weeklyDone',
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                          ),
                          const Text(
                            '/180 balls',
                            style: TextStyle(fontSize: 9.5, color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        t.weeklyWorkload,
                        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          _miniStat('Peak', '${peakSpeed.toStringAsFixed(1)} kph', AppColors.secondary),
                          const SizedBox(width: 12),
                          _miniStat('Bat Eff', '${avgEff.toStringAsFixed(0)}%', AppColors.primary),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Today: $ballsToday balls • Fatigue guard healthy',
                        style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // AI Coach Quick Bar
          ProCard(
            borderColor: AppColors.secondary.withValues(alpha: 0.45),
            onTap: () => context.push('/coach'),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.secondary.withValues(alpha: 0.16),
                  ),
                  child: const Icon(Icons.mic, color: AppColors.secondary, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${t.aiCoach} (${s.language.label})',
                        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                      ),
                      Text(
                        t.askCoachHint,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 11.5, color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.secondary),
              ],
            ),
          ),
          const SizedBox(height: 18),

          Text(t.quickStart, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.55,
            children: [
              _modeTile(
                context,
                title: t.fullTracking,
                subtitle: '6 stumps • 120 FPS',
                icon: Icons.videocam_rounded,
                color: AppColors.primary,
                onTap: () {
                  ref.read(appSettingsProvider.notifier).setSessionMode(SessionMode.fullTracking);
                  context.push('/calibrate');
                },
              ),
              _modeTile(
                context,
                title: t.batOnly,
                subtitle: '3 stumps • 4s clip',
                icon: Icons.sports_cricket,
                color: AppColors.secondary,
                onTap: () {
                  ref.read(appSettingsProvider.notifier).setSessionMode(SessionMode.battingOnly);
                  context.push('/calibrate');
                },
              ),
              _modeTile(
                context,
                title: t.sideOnSpine,
                subtitle: 'Run-up & Lumbar Check',
                icon: Icons.accessibility_new,
                color: AppColors.accent,
                onTap: () {
                  ref.read(appSettingsProvider.notifier).setSessionMode(SessionMode.sideOnSpineLoad);
                  context.push('/calibrate');
                },
              ),
              _modeTile(
                context,
                title: t.matchDrs,
                subtitle: 'LBW + Broadcast HUD',
                icon: Icons.live_tv,
                color: AppColors.danger,
                onTap: () {
                  ref.read(appSettingsProvider.notifier).setSessionMode(SessionMode.matchDrs);
                  context.push('/live');
                },
              ),
            ],
          ),
          const SizedBox(height: 18),

          // Module Studio Shortcuts
          const Text('Studios & Tools', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _shortcutChip(context, 'Replay & Telestrator', Icons.draw, '/replay'),
                const SizedBox(width: 8),
                _shortcutChip(context, '360° 3D Bat Studio', Icons.view_in_ar, '/bat-studio'),
                const SizedBox(width: 8),
                _shortcutChip(context, '2-Phone QR Sync', Icons.qr_code_2, '/pairing'),
                const SizedBox(width: 8),
                _shortcutChip(context, 'BLE Hardware Hub', Icons.bluetooth_connected, '/hardware'),
                const SizedBox(width: 8),
                _shortcutChip(context, 'Profile Setup', Icons.person_outline, '/onboarding'),
              ],
            ),
          ),
          const SizedBox(height: 18),

          // Recent Clinical Alerts
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('${t.clinicalAlerts} (${alerts.length})', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
              TextButton(
                onPressed: () => context.go('/analytics'),
                child: const Text('View All'),
              ),
            ],
          ),
          ...alerts.take(2).map(
                (a) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: ProCard(
                    borderColor: AppColors.danger.withValues(alpha: 0.45),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.warning_amber_rounded,
                          color: a.severity == AlertSeverity.critical
                              ? AppColors.danger
                              : AppColors.accent,
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      a.alertType.replaceAll('_', ' '),
                                      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
                                    ),
                                  ),
                                  StatusPill(
                                    label: '${a.measuredValue}${a.unit}',
                                    color: AppColors.danger,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                a.message,
                                style: const TextStyle(fontSize: 11.5, color: AppColors.textSecondary),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
        ],
      ),
    );
  }

  Widget _miniStat(String label, String value, Color color) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 10, color: AppColors.textMuted)),
          Text(value, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: color)),
        ],
      );

  Widget _modeTile(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return ProCard(
      onTap: onTap,
      borderColor: color.withValues(alpha: 0.35),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: color, size: 22),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
              Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 10.5, color: AppColors.textSecondary)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _shortcutChip(BuildContext context, String label, IconData icon, String route) {
    return ActionChip(
      avatar: Icon(icon, size: 16, color: AppColors.primary),
      label: Text(label, style: const TextStyle(fontSize: 12)),
      onPressed: () => context.push(route),
    );
  }
}
