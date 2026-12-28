import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../core/models/unified_telemetry.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_theme.dart';

/// Screen 8: 360° 3D Bat Kinematics Studio (All 11 Exact Live Batting Metrics).
class BatKinematicsStudioScreen extends ConsumerStatefulWidget {
  const BatKinematicsStudioScreen({super.key});

  @override
  ConsumerState<BatKinematicsStudioScreen> createState() =>
      _BatKinematicsStudioScreenState();
}

class _BatKinematicsStudioScreenState
    extends ConsumerState<BatKinematicsStudioScreen> {
  WebViewController? _webCtrl;
  bool _useNativeWebView = false;
  double _framePct = 0.60;

  @override
  void initState() {
    super.initState();
    _tryInitWebView();
  }

  void _tryInitWebView() {
    // Only instantiate WebView on mobile platforms (Android/iOS) to avoid test crashes.
    if (kIsWeb ||
        (defaultTargetPlatform != TargetPlatform.android &&
            defaultTargetPlatform != TargetPlatform.iOS)) {
      return;
    }
    try {
      _webCtrl = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setBackgroundColor(AppColors.bg)
        ..setNavigationDelegate(
          NavigationDelegate(
            onPageFinished: (_) {
              final d = ref.read(selectedDeliveryProvider);
              if (d != null && d.batKinematics.swing3dPoints.isNotEmpty) {
                final payload = jsonEncode(
                  d.batKinematics.swing3dPoints.map((p) => p.toJson()).toList(),
                );
                _webCtrl?.runJavaScript('window.loadSwingData($payload);');
              }
            },
          ),
        )
        ..loadFlutterAsset('assets/3d/swing_viewer.html');
      _useNativeWebView = true;
    } catch (_) {
      _useNativeWebView = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final d = ref.watch(selectedDeliveryProvider);
    if (d == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('360° Bat Studio')),
        body: const Center(child: Text('No batting swing data yet.')),
      );
    }

    final b = d.batKinematics;
    final metrics = <(String, String, String, Color)>[
      ('1. Max Bat Speed', '${b.maxBatSpeedKph.toStringAsFixed(1)} km/h', 'Peak swing velocity', AppColors.secondary),
      ('2. Impact Bat Speed', '${b.impactBatSpeedKph.toStringAsFixed(1)} km/h', 'At exact ball contact', AppColors.primary),
      ('3. Power Generated', '${b.powerWatts.toStringAsFixed(0)} W', 'Rotational kinetic power', AppColors.accent),
      ('4. Swing Efficiency', '${b.efficiencyPct.toStringAsFixed(1)}%', 'Impact / Max × 100', AppColors.primary),
      ('5. Time to Impact', '${b.timeToImpactMs.toStringAsFixed(0)} ms', 'Downswing duration', AppColors.secondary),
      ('6. Back-lift Angle', '${b.backliftAngleDeg.toStringAsFixed(1)}°', 'Max horizontal angle', const Color(0xFF3B82F6)),
      ('7. Back-lift Direction', '${b.backliftDirDeg.toStringAsFixed(1)}°', 'Plane vs slips/straight', const Color(0xFF3B82F6)),
      ('8. Downswing Angle', '${b.downswingAngleDeg.toStringAsFixed(1)}°', 'Arc swept to impact', const Color(0xFFF97316)),
      ('9. Downswing Direction', '${b.downswingDirDeg.toStringAsFixed(1)}°', 'Relative to stumps', const Color(0xFFF97316)),
      ('10. Bat Face Angle', '${b.batFaceAngleDeg >= 0 ? '+' : ''}${b.batFaceAngleDeg.toStringAsFixed(1)}°', '+ Off-side • - Leg-side', AppColors.accent),
      ('11. Follow-through', '${b.followThroughAngleDeg.toStringAsFixed(1)}°', 'Impact to swing finish', AppColors.purple),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('360° 3D Bat Studio'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: StatusPill(
              label: b.source == 'ble_sensor' ? 'BLE SENSOR' : 'PHONE CV',
              color: b.source == 'ble_sensor' ? AppColors.primary : AppColors.secondary,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 3D Viewer Container
          Container(
            height: 240,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
              color: AppColors.bg,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: _useNativeWebView && _webCtrl != null
                  ? WebViewWidget(controller: _webCtrl!)
                  : CustomPaint(
                      painter: _BatArcPreviewPainter(
                        points: b.swing3dPoints,
                        framePct: _framePct,
                      ),
                    ),
            ),
          ),
          Slider(
            value: _framePct,
            activeColor: AppColors.primary,
            onChanged: (v) {
              setState(() => _framePct = v);
              _webCtrl?.runJavaScript('window.setSwingFrame($v);');
            },
          ),
          const SizedBox(height: 6),

          // Efficiency Gauge Card
          ProCard(
            child: Row(
              children: [
                SizedBox(
                  width: 68,
                  height: 68,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CircularProgressIndicator(
                        value: (b.efficiencyPct / 100.0).clamp(0.0, 1.0),
                        strokeWidth: 7,
                        backgroundColor: AppColors.surfaceElevated,
                        valueColor: const AlwaysStoppedAnimation(AppColors.primary),
                      ),
                      Text(
                        '${b.efficiencyPct.toStringAsFixed(0)}%',
                        style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Timing Efficiency Index', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                      const SizedBox(height: 4),
                      Text(
                        b.efficiencyPct >= 85
                            ? 'Peak bat velocity aligns cleanly with ball impact.'
                            : 'Bat slightly decelerates before contact — delay top-hand whip.',
                        style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          const Text('All 11 Live Batting Kinematics Metrics', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1.85,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
            ),
            itemCount: metrics.length,
            itemBuilder: (_, i) {
              final (title, value, hint, color) = metrics[i];
              return ProCard(
                padding: const EdgeInsets.all(10),
                borderColor: color.withValues(alpha: 0.3),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 10.5, color: AppColors.textSecondary)),
                    Text(value, style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: color)),
                    Text(hint, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 9.5, color: AppColors.textMuted)),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _BatArcPreviewPainter extends CustomPainter {
  _BatArcPreviewPainter({required this.points, required this.framePct});
  final List<Swing3dPoint> points;
  final double framePct;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height * 0.56;
    final r = math.min(size.width, size.height) * 0.34;
    if (points.length < 2) return;

    final maxIdx = (framePct * (points.length - 1)).round().clamp(1, points.length - 1);
    for (var i = 1; i <= maxIdx; i++) {
      final p0 = points[i - 1];
      final p1 = points[i];
      final c = switch (p1.phase) {
        'backlift' => const Color(0xFF3B82F6),
        'downswing' => const Color(0xFFF97316),
        'impact' => AppColors.primary,
        _ => AppColors.purple,
      };
      canvas.drawLine(
        Offset(cx + p0.tip.x * r * 1.4, cy - (p0.tip.y - 0.8) * r * 1.2),
        Offset(cx + p1.tip.x * r * 1.4, cy - (p1.tip.y - 0.8) * r * 1.2),
        Paint()
          ..color = c
          ..strokeWidth = p1.phase == 'impact' ? 5 : 3
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _BatArcPreviewPainter old) =>
      old.framePct != framePct || old.points != points;
}
