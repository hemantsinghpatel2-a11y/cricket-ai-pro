import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/dual_ai/biomechanics/drill_engine.dart';
import '../../core/dual_ai/vision_engine/live_frame_pipeline.dart';
import '../../core/models/enums.dart';
import '../../core/models/unified_telemetry.dart';
import '../../core/providers/app_providers.dart';
import '../../core/services/pdf_report_service.dart';
import '../../core/services/video_storage_service.dart';
import '../../core/theme/app_theme.dart';
import 'widgets/cricket_painters.dart';

/// Screen 7: Production Session Analytics Hub — shows clean empty state until
/// real camera captures or gallery imports are recorded.
class AnalyticsHubScreen extends ConsumerStatefulWidget {
  const AnalyticsHubScreen({super.key});

  @override
  ConsumerState<AnalyticsHubScreen> createState() => _AnalyticsHubScreenState();
}

class _AnalyticsHubScreenState extends ConsumerState<AnalyticsHubScreen> {
  String _pitchFilter = 'length';

  Future<void> _importFromGallery() async {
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
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(appSettingsProvider);
    final deliveries = ref.watch(deliveriesProvider);
    final selected = ref.watch(selectedDeliveryProvider);
    final completedDrills = ref.watch(completedDrillsProvider);

    if (deliveries.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Session Analytics Hub')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.analytics_outlined, size: 52, color: AppColors.textMuted),
                const SizedBox(height: 12),
                const Text(
                  'No recordings yet — Open Camera to start a session',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 18),
                ElevatedButton.icon(
                  onPressed: () => context.push('/live'),
                  icon: const Icon(Icons.videocam),
                  label: const Text('Open Camera'),
                ),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  onPressed: _importFromGallery,
                  icon: const Icon(Icons.video_library_outlined),
                  label: const Text('Analyze Video from Gallery'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Session Analytics Hub'),
          actions: [
            IconButton(
              tooltip: 'Export Branded PDF',
              onPressed: () => PdfReportService.previewOrPrintPdf(
                playerName: s.playerName,
                role: s.role.label,
                deliveries: deliveries,
              ),
              icon: const Icon(Icons.picture_as_pdf_outlined, color: AppColors.accent),
            ),
            IconButton(
              tooltip: '1-Tap WhatsApp Share',
              onPressed: () => PdfReportService.shareWhatsAppSummary(
                playerName: s.playerName,
                deliveries: deliveries,
              ),
              icon: const Icon(Icons.share_outlined, color: AppColors.primary),
            ),
          ],
          bottom: const TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            indicatorColor: AppColors.primary,
            labelColor: AppColors.primary,
            unselectedLabelColor: AppColors.textSecondary,
            tabs: [
              Tab(text: 'Ball Maps'),
              Tab(text: '5/4-Axis'),
              Tab(text: 'Injury Guard'),
              Tab(text: 'Drills'),
              Tab(text: 'Recordings'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _mapsTab(deliveries, selected),
            _radarsTab(selected),
            _injuryTab(deliveries),
            _drillsTab(deliveries, s.role.label, completedDrills),
            _recordingsTab(deliveries),
          ],
        ),
      ),
    );
  }

  Widget _mapsTab(
    List<UnifiedDeliveryTelemetry> deliveries,
    UnifiedDeliveryTelemetry? selected,
  ) {
    final tracked = deliveries.where((d) => d.hasMeasuredBallSpeed).toList();
    if (tracked.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'No tracked ball flights yet.\nMark a moving ball in Live AI Pose mode to plot real pitch & beehive coordinates.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
          ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            const Text('22-Yard Pitch Map', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
            const Spacer(),
            ...['length', 'speed', 'swing'].map(
              (m) => Padding(
                padding: const EdgeInsets.only(left: 4),
                child: ChoiceChip(
                  label: Text(m.toUpperCase(), style: const TextStyle(fontSize: 10)),
                  selected: _pitchFilter == m,
                  onSelected: (_) => setState(() => _pitchFilter = m),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 240,
          child: CustomPaint(
            painter: PitchMapPainter(
              deliveries: tracked,
              filterMetric: _pitchFilter,
              selectedId: selected?.deliveryId,
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text('Stump / Beehive Map', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
        const SizedBox(height: 8),
        SizedBox(
          height: 210,
          child: CustomPaint(
            painter: BeehivePainter(
              deliveries: tracked,
              selectedId: selected?.deliveryId,
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text('Speed Trendline (km/h)', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
        const SizedBox(height: 8),
        SizedBox(
          height: 180,
          child: LineChart(
            LineChartData(
              gridData: const FlGridData(show: true, drawVerticalLine: false),
              borderData: FlBorderData(show: false),
              titlesData: const FlTitlesData(
                topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
              ),
              lineBarsData: [
                LineChartBarData(
                  isCurved: true,
                  color: AppColors.secondary,
                  barWidth: 3,
                  spots: tracked
                      .asMap()
                      .entries
                      .map((e) => FlSpot(e.key.toDouble() + 1, e.value.ballFlight.speedKph))
                      .toList(),
                  dotData: const FlDotData(show: true),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _radarsTab(UnifiedDeliveryTelemetry? selected) {
    if (selected == null || !selected.hasMeasuredPose || selected.pose.bat5Axis.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'No measured 33-keypoint pose telemetry yet.\nOpen Live AI Pose mode in front of the camera to capture real body angles.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
          ),
        ),
      );
    }
    final bat = selected.pose.bat5Axis;
    final bowl = selected.pose.bowl4Axis;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ProCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('5-Axis Batting Telemetry (Real ML Kit Pose)', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
              const SizedBox(height: 12),
              SizedBox(
                height: 220,
                child: RadarChart(
                  RadarChartData(
                    radarShape: RadarShape.polygon,
                    tickCount: 4,
                    ticksTextStyle: const TextStyle(fontSize: 8, color: AppColors.textMuted),
                    titleTextStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                    getTitle: (idx, _) => RadarChartTitle(text: bat.keys.elementAt(idx)),
                    dataSets: [
                      RadarDataSet(
                        fillColor: AppColors.primary.withValues(alpha: 0.25),
                        borderColor: AppColors.primary,
                        borderWidth: 2,
                        dataEntries: bat.values.map((v) => RadarEntry(value: v)).toList(),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        if (bowl.isNotEmpty) ...[
          const SizedBox(height: 14),
          ProCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('4-Axis Bowling Telemetry (Real ML Kit Pose)', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                const SizedBox(height: 12),
                SizedBox(
                  height: 220,
                  child: RadarChart(
                    RadarChartData(
                      radarShape: RadarShape.polygon,
                      tickCount: 4,
                      ticksTextStyle: const TextStyle(fontSize: 8, color: AppColors.textMuted),
                      titleTextStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                      getTitle: (idx, _) => RadarChartTitle(text: bowl.keys.elementAt(idx)),
                      dataSets: [
                        RadarDataSet(
                          fillColor: AppColors.secondary.withValues(alpha: 0.25),
                          borderColor: AppColors.secondary,
                          borderWidth: 2,
                          dataEntries: bowl.values.map((v) => RadarEntry(value: v)).toList(),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _injuryTab(List<UnifiedDeliveryTelemetry> deliveries) {
    final alerts = deliveries.expand((d) => d.alerts).toList();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (alerts.isEmpty)
          const ProCard(
            child: Text('No clinical alerts detected from your real recordings.'),
          )
        else
          ...alerts.map(
            (a) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ProCard(
                borderColor: a.severity == AlertSeverity.critical
                    ? AppColors.danger
                    : AppColors.accent,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            a.alertType.replaceAll('_', ' '),
                            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                          ),
                        ),
                        StatusPill(
                          label: '${a.measuredValue}${a.unit} (lim ${a.thresholdValue}${a.unit})',
                          color: a.severity == AlertSeverity.critical
                              ? AppColors.danger
                              : AppColors.accent,
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(a.message, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _drillsTab(
    List<UnifiedDeliveryTelemetry> deliveries,
    String role,
    Set<String> completed,
  ) {
    final drills = deliveries.expand((d) => d.prescriptions).toList();
    final warmups = DrillEngine.warmupRoutine(role);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (drills.isEmpty)
          const ProCard(
            child: Text('Record a live pose snapshot to receive personalized Root-Cause drills.'),
          )
        else ...[
          const Text('Root-Cause → Consequence → Drill', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
          const SizedBox(height: 8),
          ...drills.take(6).map((dr) {
            final done = completed.contains(dr.drillName);
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ProCard(
                borderColor: done ? AppColors.primary : null,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            dr.drillName,
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                              decoration: done ? TextDecoration.lineThrough : null,
                            ),
                          ),
                        ),
                        Checkbox(
                          value: done,
                          activeColor: AppColors.primary,
                          onChanged: (_) => ref.read(completedDrillsProvider.notifier).toggle(dr.drillName),
                        ),
                      ],
                    ),
                    Text('Cause: ${dr.rootCause}', style: const TextStyle(fontSize: 11.5, color: AppColors.accent)),
                    const SizedBox(height: 2),
                    Text('Consequence: ${dr.consequence}', style: const TextStyle(fontSize: 11.5, color: AppColors.textSecondary)),
                    const SizedBox(height: 4),
                    StatusPill(label: '${dr.sets} sets × ${dr.reps} reps • ${dr.category}', color: AppColors.primary),
                  ],
                ),
              ),
            );
          }),
        ],
        const SizedBox(height: 12),
        const Text('Role-Specific Warmup & Mobility', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
        const SizedBox(height: 8),
        ...warmups.map(
          (w) => Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: ProCard(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(w['name']!, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12.5)),
                  Text(w['dose']!, style: const TextStyle(color: AppColors.secondary, fontSize: 12)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _recordingsTab(List<UnifiedDeliveryTelemetry> deliveries) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: deliveries.length,
      itemBuilder: (_, i) {
        final d = deliveries[i];
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: ProCard(
            onTap: () {
              ref.read(selectedDeliveryIdProvider.notifier).select(d.deliveryId);
              context.push('/replay');
            },
            child: Row(
              children: [
                Icon(
                  d.clipPath != null ? Icons.video_file : Icons.accessibility_new,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${d.deliveryId} • ${d.sourceLabel}', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                      Text(
                        [
                          if (d.clipDurationMs != null) '${(d.clipDurationMs! / 1000).toStringAsFixed(1)}s video',
                          if (d.hasMeasuredBallSpeed) '${d.ballFlight.speedKph.toStringAsFixed(1)} km/h',
                          if (d.hasMeasuredPose) 'Knee ${d.pose.frontKneeFlexionDeg.toStringAsFixed(0)}° • Spine ${d.pose.lateralTrunkFlexionDeg.abs().toStringAsFixed(1)}°',
                          if (!d.hasMeasuredBallSpeed && !d.hasMeasuredPose) 'Tap to play & mark up in Replay',
                        ].join(' • '),
                        style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.play_arrow, color: AppColors.secondary),
              ],
            ),
          ),
        );
      },
    );
  }
}
