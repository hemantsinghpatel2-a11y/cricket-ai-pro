import 'package:material_ui/material_ui.dart';

import '../../models/unified_telemetry.dart';
import '../../theme/app_theme.dart';
import 'ball_stump_detector.dart';
import 'mediapipe_pose_service.dart';

/// Draws all 33 REAL ML Kit body keypoints, skeleton bones, lateral trunk
/// plumb line, and optional detected ball bounding box directly over `CameraPreview`.
class LivePoseOverlayPainter extends CustomPainter {
  LivePoseOverlayPainter({
    required this.pose,
    required this.mirrorX,
    this.detectedBall,
  });

  final LivePoseResult? pose;
  final bool mirrorX;
  final DetectionBox? detectedBall;

  static const List<(int, int)> _bones = [
    // Torso
    (11, 12),
    (11, 23),
    (12, 24),
    (23, 24),
    // Left arm
    (11, 13),
    (13, 15),
    (15, 17),
    (15, 19),
    (15, 21),
    // Right arm
    (12, 14),
    (14, 16),
    (16, 18),
    (16, 20),
    (16, 22),
    // Left leg
    (23, 25),
    (25, 27),
    (27, 29),
    (27, 31),
    // Right leg
    (24, 26),
    (26, 28),
    (28, 30),
    (28, 32),
    // Head / face contour
    (0, 11),
    (0, 12),
    (2, 5),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    // Draw live detected ball candidate box if CV/TFLite tracker found one.
    final ball = detectedBall;
    if (ball != null) {
      final bx = (mirrorX ? (1.0 - ball.cx) : ball.cx) * size.width;
      final by = ball.cy * size.height;
      final bw = (ball.width * size.width).clamp(18.0, 56.0);
      final bh = (ball.height * size.height).clamp(18.0, 56.0);
      final rect = Rect.fromCenter(center: Offset(bx, by), width: bw, height: bh);
      canvas.drawOval(
        rect,
        Paint()
          ..color = AppColors.accent
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5,
      );
      final tag = TextPainter(
        text: TextSpan(
          text: 'BALL ${(ball.confidence * 100).round()}%',
          style: const TextStyle(
            color: AppColors.accent,
            fontSize: 9.5,
            fontWeight: FontWeight.w800,
            backgroundColor: Colors.black54,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tag.paint(canvas, Offset(bx - tag.width / 2, by - bh / 2 - 14));
    }

    final p = pose;
    if (p == null || p.normalizedPoints.length < 33) return;

    Offset toCanvas(Vec3 v) {
      final x = (mirrorX ? (1.0 - v.x) : v.x) * size.width;
      final y = v.y * size.height;
      return Offset(x, y);
    }

    final boneColor = p.isLumbarWarning ? AppColors.danger : AppColors.primary;
    final bonePaint = Paint()
      ..color = boneColor
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round;

    // Spine vertical reference line from mid-hip
    final lHip = p.normalizedPoints[23];
    final rHip = p.normalizedPoints[24];
    if (lHip.z > 0.35 && rHip.z > 0.35) {
      final midHipCanvas = toCanvas(
        Vec3((lHip.x + rHip.x) * 0.5, (lHip.y + rHip.y) * 0.5, 1.0),
      );
      canvas.drawLine(
        midHipCanvas,
        Offset(midHipCanvas.dx, (midHipCanvas.dy - size.height * 0.35).clamp(0, size.height)),
        Paint()
          ..color = Colors.white.withValues(alpha: 0.45)
          ..strokeWidth = 1.4,
      );
    }

    // Draw bones for visible landmarks
    for (final (a, b) in _bones) {
      final pa = p.normalizedPoints[a];
      final pb = p.normalizedPoints[b];
      if (pa.z < 0.35 || pb.z < 0.35) continue;
      canvas.drawLine(toCanvas(pa), toCanvas(pb), bonePaint);
    }

    // Draw all 33 visible keypoints
    for (var i = 0; i < 33; i++) {
      final pt = p.normalizedPoints[i];
      if (pt.z < 0.35) continue;
      final isMajor = i == 11 || i == 12 || i == 23 || i == 24 || i == 25 || i == 26;
      canvas.drawCircle(
        toCanvas(pt),
        isMajor ? 5.0 : 3.0,
        Paint()..color = isMajor ? AppColors.secondary : Colors.white,
      );
    }

    // Live Lateral Trunk Flexion warning badge near shoulders
    final lSh = p.normalizedPoints[11];
    final rSh = p.normalizedPoints[12];
    if (lSh.z > 0.35 && rSh.z > 0.35) {
      final shPt = toCanvas(Vec3((lSh.x + rSh.x) * 0.5, (lSh.y + rSh.y) * 0.5, 1.0));
      final label = p.isLumbarWarning
          ? 'SPINE ${p.lateralTrunkFlexionDeg.abs().toStringAsFixed(1)}°!'
          : 'Spine ${p.lateralTrunkFlexionDeg.abs().toStringAsFixed(1)}°';
      final tp = TextPainter(
        text: TextSpan(
          text: label,
          style: TextStyle(
            color: p.isLumbarWarning ? AppColors.danger : AppColors.primary,
            fontSize: 11,
            fontWeight: FontWeight.w800,
            backgroundColor: Colors.black54,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(shPt.dx + 10, shPt.dy - 14));
    }
  }

  @override
  bool shouldRepaint(covariant LivePoseOverlayPainter old) =>
      old.pose != pose ||
      old.mirrorX != mirrorX ||
      old.detectedBall != detectedBall;
}
