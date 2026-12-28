import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/dual_ai/biomechanics/drill_engine.dart';
import '../../core/models/enums.dart';
import '../../core/models/unified_telemetry.dart';
import '../../core/providers/app_providers.dart';
import '../../core/services/pdf_report_service.dart';
import '../../core/theme/app_theme.dart';
import 'widgets/cricket_painters.dart';

/// Screen 7: Complete Session Analytics Hub (5 Tabs + PDF & WhatsApp Export).
class AnalyticsHubScreen extends ConsumerStatefulWidget {
  const AnalyticsHubScreen({super.key});

  @override
  ConsumerState<AnalyticsHubScreen> createState() => _AnalyticsHubScreenState();
}

class _AnalyticsHubScreenState extends ConsumerState<AnalyticsHubScreen> {
  String _pitchFilter = 'length';

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(appSettingsProvider);
    final deliveries = ref.watch(deliveriesProvider);
    final selected = ref.watch(selectedDeliveryProvider);
    final completedDrills = ref.watch(completedDrillsProvider);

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
              Tab(text: 'DRS & Trends'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _mapsTab(deliveries, selected),
            _radarsTab(selected),
            _injuryTab(deliveries),
            _drillsTab(deliveries, s.role.label, completedDrills),
            _drsTrendsTab(deliveries, selected),
          ],
        ),
      ),
    );
  }

  Widget _mapsTab(
    List<UnifiedDeliveryTelemetry> deliveries,
    UnifiedDeliveryTelemetry? selected,
  ) {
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
              deliveries: deliveries,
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
              deliveries: deliveries,
              selectedId: selected?.deliveryId,
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text('360° Wagon Wheel & Shot Outcomes', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
        const SizedBox(height: 8),
        SizedBox(
          height: 240,
          child: CustomPaint(painter: WagonWheelPainter(deliveries: deliveries)),
        ),
      ],
    );
  }

  Widget _radarsTab(UnifiedDeliveryTelemetry? selected) {
    if (selected == null) return const Center(child: Text('No data'));
    final bat = selected.pose.bat5Axis;
    final bowl = selected.pose.bowl4Axis;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ProCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('5-Axis Batting Telemetry (0–100)', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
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
        const SizedBox(height: 14),
        ProCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('4-Axis Bowling Telemetry (0–100)', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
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
    );
  }

  Widget _injuryTab(List<UnifiedDeliveryTelemetry> deliveries) {
    final alerts = deliveries.expand((d) => d.alerts).toList();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (alerts.isEmpty)
          const ProCard(
            child: Text('No clinical alerts detected. Spine & front-knee corridors are healthy.'),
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
                    Text(
                      a.message,
                      style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                    ),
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

  Widget _drsTrendsTab(
    List<UnifiedDeliveryTelemetry> deliveries,
    UnifiedDeliveryTelemetry? selected,
  ) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (selected != null)
          ProCard(
            borderColor: selected.ballFlight.drs.isOut ? AppColors.danger : AppColors.primary,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Grassroots DRS Simulator (Selected Ball)', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                const SizedBox(height: 10),
                Row(
                  children: [
                    _drsBox('PITCHING', selected.ballFlight.drs.pitching.label, AppColors.secondary),
                    const SizedBox(width: 8),
                    _drsBox('IMPACT', selected.ballFlight.drs.impact.label, AppColors.accent),
                    const SizedBox(width: 8),
                    _drsBox(
                      'WICKETS',
                      selected.ballFlight.drs.wickets.label,
                      selected.ballFlight.drs.wickets == DrsWickets.hitting
                          ? AppColors.danger
                          : AppColors.primary,
                    ),
                  ],
                ),
              ],
            ),
          ),
        const SizedBox(height: 16),
        ProCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Ball Speed Trendline (km/h)', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
              const SizedBox(height: 12),
              SizedBox(
                height: 200,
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
                        spots: deliveries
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
          ),
        ),
      ],
    );
  }

  Widget _drsBox(String label, String value, Color color) => Expanded(
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: color),
          ),
          child: Column(
            children: [
              Text(label, style: const TextStyle(fontSize: 9, color: AppColors.textSecondary)),
              const SizedBox(height: 4),
              Text(
                value,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w800, color: color),
              ),
            ],
          ),
        ),
      );
}
