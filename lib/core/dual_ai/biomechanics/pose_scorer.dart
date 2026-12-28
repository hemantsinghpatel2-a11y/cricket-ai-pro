import 'dart:math' as math;

import '../../models/unified_telemetry.dart';
import 'math_engine.dart';

/// Computes 5-axis batting & 4-axis bowling radar scores (0–100) from 33 landmarks.
abstract final class PoseScorer {
  static Map<String, double> scoreBat5Axis({
    required double stanceScore,
    required double headTiltDeg,
    required double backliftPlaneDeg,
    required double frontKneeFlexionDeg,
    required double contactPadOffsetCm,
  }) {
    final headScore = (100.0 - headTiltDeg.abs() * 3.8).clamp(25.0, 100.0);
    final backliftScore =
        (100.0 - (backliftPlaneDeg - 15.0).abs() * 1.9).clamp(30.0, 100.0);
    final kneeDeviation = frontKneeFlexionDeg < 110.0
        ? (110.0 - frontKneeFlexionDeg)
        : (frontKneeFlexionDeg > 130.0 ? frontKneeFlexionDeg - 130.0 : 0.0);
    final kneeScore = (100.0 - kneeDeviation * 3.0).clamp(20.0, 100.0);
    final contactScore =
        (100.0 - (contactPadOffsetCm - 12.0).abs() * 2.2).clamp(25.0, 100.0);

    return {
      'Stance': stanceScore.clamp(0.0, 100.0),
      'Head & Eyes': headScore,
      'Backlift': backliftScore,
      'Front Knee': kneeScore,
      'Contact': contactScore,
    };
  }

  static Map<String, double> scoreBowl4Axis({
    required double approachSpeedKph,
    required double frontKneeCollapseDeg,
    required double releaseHeightM,
    required double speedKph,
  }) {
    final runupScore =
        (60.0 + (approachSpeedKph - 12.0) * 4.5).clamp(35.0, 100.0);
    final braceScore = (100.0 - frontKneeCollapseDeg * 1.6).clamp(20.0, 100.0);
    final releaseScore =
        (100.0 - (releaseHeightM - 2.08).abs() * 90.0).clamp(35.0, 100.0);
    final paceSeamScore = ((speedKph / 145.0) * 100.0).clamp(30.0, 100.0);

    return {
      'Run-Up': runupScore,
      'Front Brace': braceScore,
      'Release': releaseScore,
      'Pace/Seam': paceSeamScore,
    };
  }

  /// Generates a realistic 33-keypoint cricket athlete pose (MediaPipe landmark indices 0..32)
  /// used by the pose visualizer & unit tests when live camera stream isn't active.
  static List<PoseLandmark3D> syntheticCricketPose({
    double sideBendDeg = 18.0,
    double kneeFlexDeg = 120.0,
    bool bowlingAction = false,
  }) {
    const names = [
      'nose',
      'left_eye_inner',
      'left_eye',
      'left_eye_outer',
      'right_eye_inner',
      'right_eye',
      'right_eye_outer',
      'left_ear',
      'right_ear',
      'mouth_left',
      'mouth_right',
      'left_shoulder',
      'right_shoulder',
      'left_elbow',
      'right_elbow',
      'left_wrist',
      'right_wrist',
      'left_pinky',
      'right_pinky',
      'left_index',
      'right_index',
      'left_thumb',
      'right_thumb',
      'left_hip',
      'right_hip',
      'left_knee',
      'right_knee',
      'left_ankle',
      'right_ankle',
      'left_heel',
      'right_heel',
      'left_foot_index',
      'right_foot_index',
    ];

    final bendRad = sideBendDeg * math.pi / 180.0;
    final bendDx = math.sin(bendRad) * 0.50;
    final kneeBendOffset = (180.0 - kneeFlexDeg) / 180.0 * 0.16;

    Vec3 pt(int i) => switch (i) {
          0 => Vec3(0.0 + bendDx, 1.66, 0.04),
          1 || 2 || 3 => Vec3(-0.03 + bendDx, 1.69, 0.04),
          4 || 5 || 6 => Vec3(0.03 + bendDx, 1.69, 0.04),
          7 => Vec3(-0.07 + bendDx, 1.67, 0.0),
          8 => Vec3(0.07 + bendDx, 1.67, 0.0),
          9 => Vec3(-0.02 + bendDx, 1.63, 0.04),
          10 => Vec3(0.02 + bendDx, 1.63, 0.04),
          11 => Vec3(-0.20 + bendDx, 1.44, 0.0),
          12 => Vec3(0.20 + bendDx, 1.44, 0.0),
          13 => bowlingAction
              ? Vec3(-0.34 + bendDx, 1.68, -0.05)
              : Vec3(-0.30 + bendDx, 1.18, 0.10),
          14 => bowlingAction
              ? Vec3(0.32 + bendDx, 1.72, 0.08)
              : Vec3(0.28 + bendDx, 1.16, 0.14),
          15 => bowlingAction
              ? Vec3(-0.42 + bendDx, 1.88, -0.10)
              : Vec3(-0.24 + bendDx, 0.96, 0.22),
          16 => bowlingAction
              ? Vec3(0.36 + bendDx, 1.98, 0.14)
              : Vec3(0.18 + bendDx, 0.98, 0.26),
          17 || 19 || 21 => Vec3(-0.25 + bendDx, 0.93, 0.25),
          18 || 20 || 22 => Vec3(0.20 + bendDx, 0.95, 0.28),
          23 => const Vec3(-0.12, 0.94, 0.0),
          24 => const Vec3(0.12, 0.94, 0.0),
          25 => Vec3(-0.16, 0.50, kneeBendOffset),
          26 => Vec3(0.18, 0.50, -kneeBendOffset * 0.4),
          27 => const Vec3(-0.18, 0.07, 0.08),
          28 => const Vec3(0.22, 0.07, -0.10),
          29 => const Vec3(-0.18, 0.03, 0.02),
          30 => const Vec3(0.22, 0.03, -0.14),
          31 => const Vec3(-0.18, 0.02, 0.20),
          32 => const Vec3(0.22, 0.02, -0.02),
          _ => const Vec3(0, 0, 0),
        };

    return List.generate(
      33,
      (i) => PoseLandmark3D(
        index: i,
        name: names[i],
        position: pt(i),
        visibility: 0.96,
      ),
    );
  }

  /// Convenience wrapper computing derived trunk flexion from landmarks.
  static double lateralFlexionFromLandmarks(List<PoseLandmark3D> landmarks) {
    final lHip = landmarks[23].position;
    final rHip = landmarks[24].position;
    final lSh = landmarks[11].position;
    final rSh = landmarks[12].position;
    final midHip = (lHip + rHip) * 0.5;
    final midSh = (lSh + rSh) * 0.5;
    return MathEngine.evaluateLateralTrunkFlexion(
      midHip: midHip,
      midShoulder: midSh,
    ).angleDeg;
  }
}
