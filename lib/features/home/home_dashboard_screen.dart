import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/dual_ai/vision_engine/live_frame_pipeline.dart';
import '../../core/l10n/app_strings.dart';
import '../../core/models/enums.dart';
import '../../core/providers/app_providers.dart';
import '../../core/services/video_storage_service.dart';
import '../../core/theme/app_theme.dart';

/// Screen 2: Production Home Command Dashboard — strictly real recorded/imported metrics,
/// zero fake/demo numbers, with direct Camera and Gallery Import actions.
class HomeDashboardScreen extends ConsumerWidget {
  const HomeDashboardScreen({super.key});

  Future<void> _importFromGallery(BuildContext context, WidgetRef ref) async {
    final savedPath = await VideoStorageService.pickVideoFromGallery();
    if (savedPath == null) return;
    final durationMs = await VideoStorageService.readVideoDurationMs(savedPath);
    final s = ref.read(appSettingsProvider);
    final entry = RealTelemetryBuilder.fromRealCapture(
      deliveryId: 'gal-${DateTime.now().millisecondsSinceEpoch % 100000}',
      sessionId: 'gallery-import',
      sourceLabel: 'Gallery Import',
      ballType: s.ballType,
      feedType: s.feedType,
      clipPath: savedPath,
      clipDurationMs: durationMs,
    );
    ref.read(deliveriesProvider.notifier).addDelivery(entry);
    ref.read(selectedDeliveryIdProvider.notifier).select(entry.deliveryId);
    if (context.mounted) {
      context.push('/replay');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(appSettingsProvider);
    final deliveries = ref.watch(deliveriesProvider);
    final t = AppStrings(s.language);

    final speedSamples = deliveries
        .where((d) => d.hasMeasuredBallSpeed && d.ballFlight.speedKph > 0)
        .map((d) => d.ballFlight.speedKph)
        .toList();
    final peakSpeed = speedSamples.isEmpty
        ? null
        : speedSamples.reduce((a, b) => a > b ? a : b);
    final batSamples = deliveries
        .where((d) => d.hasMeasuredBat && d.batKinematics.efficiencyPct > 0)
        .map((d) => d.batKinematics.efficiencyPct)
        .toList();
    final avgEff = batSamples.isEmpty
        ? null
        : batSamples.reduce((a, b) => a + b) / batSamples.length;
    final alerts = deliveries.expand((d) => d.alerts).toList();
    const weeklyCap = 180;
    final recordedCount = deliveries.length;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t.dashboardTitle),
            Text(
              '${s.playerName} • ${s.role.label} • ${s.ballType.label}',
              style: const TextStyle(
                fontSize: 11,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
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
                  label: '$recordedCount Clips',
                  color: AppColors.accent,
                  icon: Icons.video_file_outlined,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Primary Real Actions: Open Camera + Analyze Video from Gallery
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => context.push('/live'),
                  icon: const Icon(Icons.videocam),
                  label: const Text('Open Camera'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _importFromGallery(context, ref),
                  icon: const Icon(Icons.video_library_outlined),
                  label: const Text('Import Video'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Real Session Counter & Measured Peak Telemetry
          ProCard(
            child: Row(
              children: [
                SizedBox(
                  width: 88,
                  height: 88,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CircularProgressIndicator(
                        value: (recordedCount / weeklyCap).clamp(0.0, 1.0),
                        strokeWidth: 8,
                        backgroundColor: AppColors.surfaceElevated,
                        valueColor: const AlwaysStoppedAnimation(AppColors.primary),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '$recordedCount',
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                          ),
                          const Text(
                            'recorded',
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
                          _miniStat(
                            'Peak Speed',
                            peakSpeed != null ? '${peakSpeed.toStringAsFixed(1)} kph' : '—',
                            AppColors.secondary,
                          ),
                          const SizedBox(width: 14),
                          _miniStat(
                            'Bat Eff',
                            avgEff != null ? '${avgEff.toStringAsFixed(0)}%' : '—',
                            AppColors.primary,
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        recordedCount == 0
                            ? 'No recordings yet — Open Camera or import a video.'
                            : 'Showing verified data from $recordedCount real capture(s).',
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
                subtitle: 'AR setup • Real camera',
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
                subtitle: '3 stumps • Live ML Kit',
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
                title: 'Analyze Video from Gallery',
                subtitle: 'Import real .mp4 clip',
                icon: Icons.upload_file,
                color: AppColors.purple,
                onTap: () => _importFromGallery(context, ref),
              ),
            ],
          ),
          const SizedBox(height: 18),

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

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('${t.clinicalAlerts} (${alerts.length})', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
              if (alerts.isNotEmpty)
                TextButton(
                  onPressed: () => context.go('/analytics'),
                  child: const Text('View All'),
                ),
            ],
          ),
          if (alerts.isEmpty)
            const ProCard(
              child: Text(
                'No clinical alerts yet. Record a real session with Live AI Pose to detect spinal or knee strain.',
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
              ),
            )
          else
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
