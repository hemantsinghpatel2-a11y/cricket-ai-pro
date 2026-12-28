import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/dual_ai/vision_engine/homography_solver.dart';
import '../../core/l10n/app_strings.dart';
import '../../core/models/enums.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_theme.dart';

/// Screen 3: Guided AR Camera Calibration & Pre-Flight Checks.
class ArCalibrationScreen extends ConsumerStatefulWidget {
  const ArCalibrationScreen({super.key});

  @override
  ConsumerState<ArCalibrationScreen> createState() => _ArCalibrationScreenState();
}

class _ArCalibrationScreenState extends ConsumerState<ArCalibrationScreen> {
  bool _manualMode = false;
  final List<Offset> _corners = [
    const Offset(0.22, 0.78),
    const Offset(0.78, 0.78),
    const Offset(0.60, 0.28),
    const Offset(0.40, 0.28),
  ];

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(appSettingsProvider);
    final t = AppStrings(s.language);
    final solver = HomographySolver.fromFourCorners(
      imagePoints: _corners.map((o) => Point2D(o.dx * 1000, o.dy * 1000)).toList(),
      battingOnlyThreeStumps: s.sessionMode == SessionMode.battingOnly,
    );
    final confidence = solver.validateCalibration(
      _corners.map((o) => Point2D(o.dx * 1000, o.dy * 1000)).toList(),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(t.calibrationTitle),
        actions: [
          TextButton.icon(
            onPressed: () => setState(() => _manualMode = !_manualMode),
            icon: Icon(_manualMode ? Icons.auto_fix_high : Icons.touch_app, size: 18),
            label: Text(_manualMode ? 'Auto AR' : '4-Point'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Mode Selector
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: SessionMode.values
                  .map((m) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(m.label),
                          selected: s.sessionMode == m,
                          onSelected: (_) => ref.read(appSettingsProvider.notifier).setSessionMode(m),
                        ),
                      ))
                  .toList(),
            ),
          ),
          const SizedBox(height: 12),

          // Simulated Camera Viewfinder + AR Stump Alignment Overlay
          Container(
            height: 290,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF0E1D1B), Color(0xFF0B1410)],
              ),
              border: Border.all(color: AppColors.primary.withValues(alpha: 0.45)),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final w = constraints.maxWidth;
                final h = constraints.maxHeight;
                return Stack(
                  children: [
                    CustomPaint(
                      size: Size(w, h),
                      painter: _CalibrationGuidePainter(
                        mode: s.sessionMode,
                        corners: _corners,
                      ),
                    ),
                    if (_manualMode)
                      ...List.generate(_corners.length, (i) {
                        final px = _corners[i].dx * w;
                        final py = _corners[i].dy * h;
                        return Positioned(
                          left: px - 14,
                          top: py - 14,
                          child: GestureDetector(
                            onPanUpdate: (d) {
                              setState(() {
                                _corners[i] = Offset(
                                  (_corners[i].dx + d.delta.dx / w).clamp(0.08, 0.92),
                                  (_corners[i].dy + d.delta.dy / h).clamp(0.12, 0.90),
                                );
                              });
                            },
                            child: Container(
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.accent.withValues(alpha: 0.85),
                                border: Border.all(color: Colors.white, width: 2),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                '${i + 1}',
                                style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w800, fontSize: 11),
                              ),
                            ),
                          ),
                        );
                      }),
                    Positioned(
                      top: 10,
                      left: 10,
                      child: StatusPill(
                        label: 'Homography ${(confidence * 100).toStringAsFixed(0)}%',
                        color: confidence > 0.7 ? AppColors.primary : AppColors.accent,
                      ),
                    ),
                    Positioned(
                      bottom: 10,
                      left: 12,
                      right: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          _manualMode
                              ? 'Drag corners 1–4 onto pitch edges for manual perspective lock.'
                              : s.sessionMode.guidance,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 11.5, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: 14),

          // Pre-Flight Hardware Checklist
          ProCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Pre-Flight Readiness Checks', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                const SizedBox(height: 10),
                _checkRow('FPS Hardware Lock', '1080p @ 120 FPS (1/2000s shutter)', true),
                _checkRow('Ambient Outdoor Light', 'Lux 14,200 — crisp ball contrast', true),
                _checkRow('Tripod Stability (IMU)', '0.02° drift • Locked', true),
                _checkRow('Free Storage & Thermal', '18.4 GB free • 34.2°C nominal', true),
                _checkRow('Battery Headroom', '84% • ~2.5 hr net session', true),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Feed & Ball Preset Selector
          ProCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Feed Mode & Ball Preset', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: FeedType.values
                      .map((f) => ChoiceChip(
                            label: Text(f.label),
                            selected: s.feedType == f,
                            onSelected: (_) => ref.read(appSettingsProvider.notifier).setFeedType(f),
                          ))
                      .toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          ElevatedButton.icon(
            onPressed: () => context.push('/live'),
            icon: const Icon(Icons.fiber_manual_record),
            label: Text('${t.startSession} (120 FPS)'),
          ),
        ],
      ),
    );
  }

  Widget _checkRow(String title, String subtitle, bool ok) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(
          children: [
            Icon(ok ? Icons.check_circle : Icons.error_outline,
                color: ok ? AppColors.primary : AppColors.accent, size: 18),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12.5)),
                  Text(subtitle, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                ],
              ),
            ),
          ],
        ),
      );
}

class _CalibrationGuidePainter extends CustomPainter {
  _CalibrationGuidePainter({required this.mode, required this.corners});
  final SessionMode mode;
  final List<Offset> corners;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final path = Path()
      ..moveTo(corners[0].dx * w, corners[0].dy * h)
      ..lineTo(corners[1].dx * w, corners[1].dy * h)
      ..lineTo(corners[2].dx * w, corners[2].dy * h)
      ..lineTo(corners[3].dx * w, corners[3].dy * h)
      ..close();

    canvas.drawPath(path, Paint()..color = AppColors.primary.withValues(alpha: 0.12));
    canvas.drawPath(
      path,
      Paint()
        ..color = AppColors.primary
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );

    // Target stump alignment boxes
    final boxPaint = Paint()
      ..color = AppColors.secondary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    if (mode == SessionMode.sideOnSpineLoad) {
      // Horizontal run-up & vertical spine plumb guide
      canvas.drawLine(
        Offset(w * 0.5, 20),
        Offset(w * 0.5, h - 20),
        Paint()..color = AppColors.accent..strokeWidth = 2,
      );
      canvas.drawLine(
        Offset(20, h * 0.72),
        Offset(w - 20, h * 0.72),
        boxPaint,
      );
    } else {
      // Striker 3 stumps box
      canvas.drawRect(Rect.fromCenter(center: Offset(w * 0.5, h * 0.30), width: 34, height: 42), boxPaint);
      if (mode == SessionMode.fullTracking || mode == SessionMode.matchDrs) {
        // Non-striker 3 stumps box
        canvas.drawRect(Rect.fromCenter(center: Offset(w * 0.5, h * 0.74), width: 70, height: 64), boxPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _CalibrationGuidePainter old) => true;
}
