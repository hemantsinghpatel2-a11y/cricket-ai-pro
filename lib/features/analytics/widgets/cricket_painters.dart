import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../core/models/enums.dart';
import '../../../core/models/unified_telemetry.dart';
import '../../../core/theme/app_theme.dart';

/// 22-yard cricket pitch map divided into Yorker / Full / Good / Short zones.
class PitchMapPainter extends CustomPainter {
  PitchMapPainter({
    required this.deliveries,
    this.filterMetric = 'length',
    this.selectedId,
  });

  final List<UnifiedDeliveryTelemetry> deliveries;
  final String filterMetric; // 'length' | 'speed' | 'swing'
  final String? selectedId;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final padX = w * 0.14;
    final pitchRect = Rect.fromLTWH(padX, 12, w - padX * 2, h - 24);

    // Outfield surround
    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(14)),
      Paint()..color = const Color(0xFF0E1D16),
    );

    // Pitch strip base
    canvas.drawRRect(
      RRect.fromRectAndRadius(pitchRect, const Radius.circular(8)),
      Paint()..color = const Color(0xFF262A22),
    );

    // Length zones (top = striker stumps at y=20.12m, bottom = bowler at y=0m)
    void drawZone(double topFrac, double bottomFrac, Color color, String label) {
      final r = Rect.fromLTRB(
        pitchRect.left,
        pitchRect.top + pitchRect.height * topFrac,
        pitchRect.right,
        pitchRect.top + pitchRect.height * bottomFrac,
      );
      canvas.drawRect(r, Paint()..color = color.withValues(alpha: 0.14));
      canvas.drawLine(
        Offset(r.left, r.bottom),
        Offset(r.right, r.bottom),
        Paint()
          ..color = color.withValues(alpha: 0.35)
          ..strokeWidth = 1,
      );
      final tp = TextPainter(
        text: TextSpan(
          text: label,
          style: TextStyle(
            color: color.withValues(alpha: 0.85),
            fontSize: 9,
            fontWeight: FontWeight.w700,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(r.left + 6, r.top + 4));
    }

    drawZone(0.0, 0.14, AppColors.zoneYorker, 'YORKER');
    drawZone(0.14, 0.36, AppColors.zoneFull, 'FULL');
    drawZone(0.36, 0.62, AppColors.zoneGood, 'GOOD');
    drawZone(0.62, 1.0, AppColors.zoneShort, 'SHORT');

    // Stump lines (3 stumps at top)
    final stumpCenter = pitchRect.center.dx;
    final stumpPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2.5;
    for (final dx in [-10.0, 0.0, 10.0]) {
      canvas.drawCircle(Offset(stumpCenter + dx, pitchRect.top + 6), 2.5, stumpPaint);
    }

    // Popping crease
    final creaseY = pitchRect.top + pitchRect.height * 0.08;
    canvas.drawLine(
      Offset(pitchRect.left + 8, creaseY),
      Offset(pitchRect.right - 8, creaseY),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.55)
        ..strokeWidth = 1.5,
    );

    // Bounce dots
    for (final d in deliveries) {
      final bxNorm = (d.ballFlight.bouncePos.x / 1.525).clamp(-0.92, 0.92);
      final px = stumpCenter + bxNorm * (pitchRect.width * 0.44);
      final distFromBatter = (20.12 - d.ballFlight.bouncePos.y).clamp(0.0, 14.0);
      final py = pitchRect.top + (distFromBatter / 14.0) * pitchRect.height;

      final dotColor = switch (filterMetric) {
        'speed' => d.ballFlight.speedKph >= 132
            ? AppColors.danger
            : d.ballFlight.speedKph >= 128
                ? AppColors.accent
                : AppColors.secondary,
        'swing' => d.ballFlight.swingDeg >= 0 ? AppColors.primary : AppColors.purple,
        _ => switch (d.ballFlight.lengthLabel) {
            'Yorker' => AppColors.zoneYorker,
            'Full' => AppColors.zoneFull,
            'Good' => AppColors.zoneGood,
            _ => AppColors.zoneShort,
          },
      };

      final isSelected = d.deliveryId == selectedId;
      if (isSelected) {
        canvas.drawCircle(
          Offset(px, py),
          11,
          Paint()
            ..color = Colors.white.withValues(alpha: 0.35)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2,
        );
      }
      canvas.drawCircle(
        Offset(px, py),
        isSelected ? 7.5 : 6.0,
        Paint()..color = dotColor,
      );
      canvas.drawCircle(
        Offset(px, py),
        isSelected ? 7.5 : 6.0,
        Paint()
          ..color = Colors.black.withValues(alpha: 0.6)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1,
      );
    }
  }

  @override
  bool shouldRepaint(covariant PitchMapPainter old) =>
      old.deliveries != deliveries ||
      old.filterMetric != filterMetric ||
      old.selectedId != selectedId;
}

/// Front-on 3-stump Beehive map plotting crossing height & line.
class BeehivePainter extends CustomPainter {
  BeehivePainter({required this.deliveries, this.selectedId});

  final List<UnifiedDeliveryTelemetry> deliveries;
  final String? selectedId;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(14)),
      Paint()..color = const Color(0xFF0E1520),
    );

    // Ground baseline
    final groundY = h - 22;
    canvas.drawLine(
      Offset(20, groundY),
      Offset(w - 20, groundY),
      Paint()
        ..color = AppColors.border
        ..strokeWidth = 2,
    );

    // Stump box (scaled: -0.45m..+0.45m horizontally, 0..1.1m vertically)
    double toPxX(double mx) => w / 2 + (mx / 0.50) * (w * 0.42);
    double toPxY(double mz) => groundY - (mz / 1.10) * (h - 42);

    // Subtle zone grid
    final gridPaint = Paint()
      ..color = AppColors.border.withValues(alpha: 0.45)
      ..strokeWidth = 1;
    canvas.drawRect(
      Rect.fromLTRB(toPxX(-0.1143), toPxY(0.711), toPxX(0.1143), groundY),
      Paint()..color = AppColors.primary.withValues(alpha: 0.08),
    );
    for (final z in [0.25, 0.50, 0.711, 0.95]) {
      final y = toPxY(z);
      canvas.drawLine(Offset(20, y), Offset(w - 20, y), gridPaint);
    }

    // Draw 3 wooden/neon stumps & bails
    final stumpPaint = Paint()
      ..color = const Color(0xFFE2E8F0)
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;
    for (final sx in [-0.1143, 0.0, 0.1143]) {
      canvas.drawLine(
        Offset(toPxX(sx), groundY),
        Offset(toPxX(sx), toPxY(0.711)),
        stumpPaint,
      );
    }
    canvas.drawLine(
      Offset(toPxX(-0.1143), toPxY(0.725)),
      Offset(toPxX(0.1143), toPxY(0.725)),
      Paint()
        ..color = AppColors.accent
        ..strokeWidth = 4,
    );

    // Labels
    final labelPainter = TextPainter(
      text: const TextSpan(
        text: 'OFF',
        style: TextStyle(color: AppColors.textMuted, fontSize: 10, fontWeight: FontWeight.w700),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    labelPainter.paint(canvas, Offset(20, groundY + 4));
    final legPainter = TextPainter(
      text: const TextSpan(
        text: 'LEG',
        style: TextStyle(color: AppColors.textMuted, fontSize: 10, fontWeight: FontWeight.w700),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    legPainter.paint(canvas, Offset(w - 42, groundY + 4));

    // Plot deliveries
    for (final d in deliveries) {
      final px = toPxX(d.ballFlight.stumpCrossPos.x.clamp(-0.48, 0.48));
      final py = toPxY(d.ballFlight.stumpCrossPos.z.clamp(0.02, 1.05));
      final color = switch (d.ballFlight.drs.wickets) {
        DrsWickets.hitting => AppColors.danger,
        DrsWickets.umpiresCall => AppColors.accent,
        DrsWickets.missing => AppColors.secondary,
      };
      final sel = d.deliveryId == selectedId;
      canvas.drawCircle(
        Offset(px, py),
        sel ? 8.5 : 6.5,
        Paint()..color = color.withValues(alpha: 0.9),
      );
      if (sel) {
        canvas.drawCircle(
          Offset(px, py),
          12,
          Paint()
            ..color = Colors.white
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant BeehivePainter old) =>
      old.deliveries != deliveries || old.selectedId != selectedId;
}

/// Interactive 360° Wagon Wheel ground visualization.
class WagonWheelPainter extends CustomPainter {
  WagonWheelPainter({required this.deliveries});
  final List<UnifiedDeliveryTelemetry> deliveries;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) * 0.44;

    // Outfield grass circle
    canvas.drawCircle(center, radius, Paint()..color = const Color(0xFF0E291A));
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = AppColors.primary.withValues(alpha: 0.55)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );

    // 30-yard inner circle
    canvas.drawCircle(
      center,
      radius * 0.48,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.25)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );

    // Pitch rectangle
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: center, width: 10, height: 34),
        const Radius.circular(2),
      ),
      Paint()..color = const Color(0xFF8B7355),
    );

    // Field sector labels
    void sectorLabel(String text, double angleDeg) {
      final rad = (angleDeg - 90) * math.pi / 180.0;
      final pos = Offset(
        center.dx + math.cos(rad) * radius * 0.78,
        center.dy + math.sin(rad) * radius * 0.78,
      );
      final tp = TextPainter(
        text: TextSpan(
          text: text,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.48),
            fontSize: 8.5,
            fontWeight: FontWeight.w700,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(pos.dx - tp.width / 2, pos.dy - tp.height / 2));
    }

    sectorLabel('MID-OFF', 20);
    sectorLabel('COVER', 72);
    sectorLabel('POINT', 112);
    sectorLabel('3RD MAN', 155);
    sectorLabel('FINE LEG', 208);
    sectorLabel('MID-WKT', 280);
    sectorLabel('MID-ON', 332);

    // Shot lines
    for (final d in deliveries) {
      final rad = (d.wagonAngleDeg - 90) * math.pi / 180.0;
      final endR = radius * d.wagonDistPct.clamp(0.15, 0.98);
      final end = Offset(
        center.dx + math.cos(rad) * endR,
        center.dy + math.sin(rad) * endR,
      );
      final color = switch (d.contactQuality) {
        ContactQuality.middled =>
          d.wagonDistPct > 0.85 ? AppColors.purple : AppColors.primary,
        ContactQuality.edge => AppColors.danger,
        ContactQuality.mistimed => AppColors.accent,
        _ => AppColors.textMuted,
      };
      canvas.drawLine(
        center,
        end,
        Paint()
          ..color = color.withValues(alpha: 0.85)
          ..strokeWidth = d.wagonDistPct > 0.85 ? 2.8 : 2.0
          ..strokeCap = StrokeCap.round,
      );
      canvas.drawCircle(end, 3.6, Paint()..color = color);
    }
  }

  @override
  bool shouldRepaint(covariant WagonWheelPainter old) =>
      old.deliveries != deliveries;
}

/// Renders 33-keypoint MediaPipe 3D pose skeleton + lateral flexion vertical plumb line.
class Skeleton3DPainter extends CustomPainter {
  Skeleton3DPainter({
    required this.landmarks,
    required this.lateralFlexionDeg,
    required this.kneeFlexionDeg,
    this.showLabels = true,
  });

  final List<PoseLandmark3D> landmarks;
  final double lateralFlexionDeg;
  final double kneeFlexionDeg;
  final bool showLabels;

  static const List<(int, int)> _connections = [
    (11, 12), // shoulders
    (11, 13), (13, 15), // left arm
    (12, 14), (14, 16), // right arm
    (11, 23), (12, 24), // torso
    (23, 24), // hips
    (23, 25), (25, 27), (27, 31), // left leg
    (24, 26), (26, 28), (28, 32), // right leg
    (0, 11), (0, 12), // head-shoulder
  ];

  @override
  void paint(Canvas canvas, Size size) {
    if (landmarks.length < 33) return;
    final cx = size.width / 2;
    final scale = size.height * 0.44;
    final bottomY = size.height - 16;

    Offset proj(Vec3 p) => Offset(cx + p.x * scale, bottomY - p.y * scale);

    // Vertical spine plumb line from mid-hip
    final midHip = (landmarks[23].position + landmarks[24].position) * 0.5;
    final hipPt = proj(midHip);
    canvas.drawLine(
      hipPt,
      Offset(hipPt.dx, 14),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.25)
        ..strokeWidth = 1.2,
    );

    final isSpineRisk = lateralFlexionDeg.abs() > 28.0;
    final bonePaint = Paint()
      ..color = isSpineRisk ? AppColors.danger : AppColors.secondary
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round;

    for (final (a, b) in _connections) {
      canvas.drawLine(proj(landmarks[a].position), proj(landmarks[b].position), bonePaint);
    }

    // Joints
    for (final lm in landmarks) {
      if (lm.index > 0 && lm.index < 11) continue; // simplify tiny facial landmarks
      final pt = proj(lm.position);
      final isKey = lm.index == 11 ||
          lm.index == 12 ||
          lm.index == 23 ||
          lm.index == 24 ||
          lm.index == 25 ||
          lm.index == 26;
      canvas.drawCircle(
        pt,
        isKey ? 5.0 : 3.2,
        Paint()..color = isKey ? AppColors.primary : Colors.white,
      );
    }

    if (showLabels) {
      final kneePt = proj(landmarks[25].position);
      final kneeTag = TextPainter(
        text: TextSpan(
          text: 'Knee ${kneeFlexionDeg.toStringAsFixed(0)}°',
          style: const TextStyle(
            color: AppColors.primary,
            fontSize: 10,
            fontWeight: FontWeight.w700,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      kneeTag.paint(canvas, Offset(kneePt.dx - 70, kneePt.dy - 8));

      final midSh = (landmarks[11].position + landmarks[12].position) * 0.5;
      final shPt = proj(midSh);
      final spineTag = TextPainter(
        text: TextSpan(
          text: 'Bend ${lateralFlexionDeg.toStringAsFixed(1)}°',
          style: TextStyle(
            color: isSpineRisk ? AppColors.danger : AppColors.accent,
            fontSize: 10,
            fontWeight: FontWeight.w700,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      spineTag.paint(canvas, Offset(shPt.dx + 14, shPt.dy - 6));
    }
  }

  @override
  bool shouldRepaint(covariant Skeleton3DPainter old) =>
      old.landmarks != landmarks ||
      old.lateralFlexionDeg != lateralFlexionDeg ||
      old.kneeFlexionDeg != kneeFlexionDeg;
}

/// Telestrator stroke types for coach frame markup.
enum TelestratorTool { pen, line, arrow, circle, angle }

class TelestratorStroke {
  TelestratorStroke({
    required this.tool,
    required this.color,
    required this.points,
  });

  final TelestratorTool tool;
  final Color color;
  final List<Offset> points;

  /// Computes angle in degrees if tool == angle and >= 3 points exist.
  double? get angleDegrees {
    if (tool != TelestratorTool.angle || points.length < 3) return null;
    final a = points[0];
    final b = points[1];
    final c = points[2];
    final v1 = a - b;
    final v2 = c - b;
    final denom = v1.distance * v2.distance;
    if (denom < 1e-4) return null;
    final cosA = ((v1.dx * v2.dx + v1.dy * v2.dy) / denom).clamp(-1.0, 1.0);
    return math.acos(cosA) * 180.0 / math.pi;
  }
}

class TelestratorPainter extends CustomPainter {
  TelestratorPainter({required this.strokes});
  final List<TelestratorStroke> strokes;

  @override
  void paint(Canvas canvas, Size size) {
    for (final s in strokes) {
      if (s.points.isEmpty) continue;
      final paint = Paint()
        ..color = s.color
        ..strokeWidth = 3.0
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke;

      switch (s.tool) {
        case TelestratorTool.pen:
          final path = Path()..moveTo(s.points.first.dx, s.points.first.dy);
          for (var i = 1; i < s.points.length; i++) {
            path.lineTo(s.points[i].dx, s.points[i].dy);
          }
          canvas.drawPath(path, paint);
        case TelestratorTool.line:
          canvas.drawLine(s.points.first, s.points.last, paint);
        case TelestratorTool.arrow:
          final p1 = s.points.first;
          final p2 = s.points.last;
          canvas.drawLine(p1, p2, paint);
          final ang = math.atan2(p2.dy - p1.dy, p2.dx - p1.dx);
          const head = 12.0;
          canvas.drawLine(
            p2,
            Offset(p2.dx - head * math.cos(ang - 0.5), p2.dy - head * math.sin(ang - 0.5)),
            paint,
          );
          canvas.drawLine(
            p2,
            Offset(p2.dx - head * math.cos(ang + 0.5), p2.dy - head * math.sin(ang + 0.5)),
            paint,
          );
        case TelestratorTool.circle:
          final center = s.points.first;
          final r = (s.points.last - center).distance;
          canvas.drawCircle(center, r, paint);
        case TelestratorTool.angle:
          if (s.points.length >= 2) {
            canvas.drawLine(s.points[0], s.points[1], paint);
          }
          if (s.points.length >= 3) {
            canvas.drawLine(s.points[1], s.points[2], paint);
            final deg = s.angleDegrees;
            if (deg != null) {
              final tp = TextPainter(
                text: TextSpan(
                  text: '${deg.toStringAsFixed(1)}°',
                  style: TextStyle(
                    color: s.color,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    backgroundColor: Colors.black54,
                  ),
                ),
                textDirection: TextDirection.ltr,
              )..layout();
              tp.paint(canvas, s.points[1] + const Offset(8, -18));
            }
          }
      }
    }
  }

  @override
  bool shouldRepaint(covariant TelestratorPainter old) => true;
}
