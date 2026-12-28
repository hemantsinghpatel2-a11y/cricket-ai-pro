import 'dart:math' as math;

import '../../models/enums.dart';
import '../../models/unified_telemetry.dart';

/// Standard cricket pitch geometry constants (meters).
abstract final class PitchConstants {
  static const double pitchLengthM = 20.12; // 22 yards
  static const double pitchWidthM = 3.05; // 10 feet
  static const double stumpHeightM = 0.711; // 28 inches
  static const double stumpWidthM = 0.2286; // 9 inches
  static const double stumpHalfWidthM = stumpWidthM / 2.0;
  static const double poppingCreaseM = 1.22; // 4 feet from stumps
  static const double gravityMps2 = 9.80665;
  static const double leatherBallRadiusM = 0.0355; // ~71 mm diameter
  static const double tennisBallRadiusM = 0.0335; // ~67 mm diameter
}

/// Pure-Dart physics & 3D biomechanics math engine implementing all 9 core formulas.
abstract final class MathEngine {
  /// 1. Time-of-Flight Ball Speed with gravity correction for vertical release-to-bounce arc.
  /// Returns speed in km/h.
  static double calculateBallSpeedKph({
    required Vec3 releasePos,
    required Vec3 bouncePos,
    required double deltaTSec,
    bool applyGravityCorrection = true,
  }) {
    if (deltaTSec <= 0) {
      throw ArgumentError.value(deltaTSec, 'deltaTSec', 'Must be > 0 seconds');
    }
    final dx = bouncePos.x - releasePos.x;
    final dy = bouncePos.y - releasePos.y;
    var dz = bouncePos.z - releasePos.z;
    if (applyGravityCorrection) {
      // Remove pure gravitational drop component to recover release velocity magnitude.
      final gravityDrop = 0.5 * PitchConstants.gravityMps2 * deltaTSec * deltaTSec;
      final effectiveDz = dz + gravityDrop;
      final vx = dx / deltaTSec;
      final vy = dy / deltaTSec;
      final vz = effectiveDz / deltaTSec;
      return math.sqrt(vx * vx + vy * vy + vz * vz) * 3.6;
    }
    final distance3d = math.sqrt(dx * dx + dy * dy + dz * dz);
    return (distance3d / deltaTSec) * 3.6;
  }

  /// 2. 3D Joint Angle (a - b - c) in degrees at vertex b.
  static double jointAngleDeg(Vec3 a, Vec3 b, Vec3 c) {
    final ab = a - b;
    final cb = c - b;
    final magAb = _magnitude(ab);
    final magCb = _magnitude(cb);
    if (magAb < 1e-9 || magCb < 1e-9) return 0.0;
    final dot = ab.x * cb.x + ab.y * cb.y + ab.z * cb.z;
    final cosine = (dot / (magAb * magCb)).clamp(-1.0, 1.0);
    return math.acos(cosine) * (180.0 / math.pi);
  }

  /// 3. Batting Front-Knee Flexion check. Optimal window: 110.0° – 130.0°.
  static FrontKneeStatus evaluateBattingFrontKnee(double angleDeg) {
    if (angleDeg < 110.0) {
      return FrontKneeStatus.overCollapsed;
    }
    if (angleDeg > 130.0) {
      return FrontKneeStatus.tooStraight;
    }
    return FrontKneeStatus.optimal;
  }

  /// 4. Bowling Front-Knee Collapse delta (initial contact minus minimum angle during landing).
  /// Flags when collapse > 35.0°.
  static ({double collapseDeg, bool isFlagged}) evaluateBowlingKneeCollapse({
    required double initialContactAngleDeg,
    required double minLandingAngleDeg,
    double thresholdDeg = 35.0,
  }) {
    final collapse = math.max(0.0, initialContactAngleDeg - minLandingAngleDeg);
    return (collapseDeg: collapse, isFlagged: collapse > thresholdDeg);
  }

  /// 5. Lateral Trunk Flexion (Coronal Plane): angle between spine vector
  /// (midHip -> midShoulder) and vertical Y-axis (or Z-axis in pitch coordinates).
  /// Triggers Lumbar Spine Alert if abs(angle) > 28.0°.
  /// Note: uses MediaPipe world convention where Y is vertical axis.
  static ({double angleDeg, bool isLumbarAlert}) evaluateLateralTrunkFlexion({
    required Vec3 midHip,
    required Vec3 midShoulder,
    double thresholdDeg = 28.0,
    bool yIsVertical = true,
  }) {
    final spine = midShoulder - midHip;
    final lateral = spine.x;
    final vertical = yIsVertical ? spine.y.abs() : spine.z.abs();
    if (lateral.abs() < 1e-9 && vertical < 1e-9) {
      return (angleDeg: 0.0, isLumbarAlert: false);
    }
    final angleDeg = math.atan2(lateral, vertical) * (180.0 / math.pi);
    return (angleDeg: angleDeg, isLumbarAlert: angleDeg.abs() > thresholdDeg);
  }

  /// 6. Hip-Shoulder Separation in the transverse X-Z plane.
  /// Computes smallest angular difference between shoulder azimuth and hip azimuth.
  /// Triggers Mixed-Action Alert if counter-rotation exceeds 30.0°.
  static ({double separationDeg, bool isMixedAction}) evaluateHipShoulderSeparation({
    required Vec3 leftHip,
    required Vec3 rightHip,
    required Vec3 leftShoulder,
    required Vec3 rightShoulder,
    double thresholdDeg = 30.0,
  }) {
    final hipVecX = rightHip.x - leftHip.x;
    final hipVecZ = rightHip.z - leftHip.z;
    final shoulderVecX = rightShoulder.x - leftShoulder.x;
    final shoulderVecZ = rightShoulder.z - leftShoulder.z;

    final hipAzimuth = math.atan2(hipVecZ, hipVecX) * (180.0 / math.pi);
    final shoulderAzimuth = math.atan2(shoulderVecZ, shoulderVecX) * (180.0 / math.pi);
    var diff = (shoulderAzimuth - hipAzimuth).abs() % 360.0;
    if (diff > 180.0) diff = 360.0 - diff;

    return (separationDeg: diff, isMixedAction: diff > thresholdDeg);
  }

  /// 7. Landing Load Proxy (Newtons):
  /// F_est = body_mass_kg * (g + delta_v_vertical / contact_duration_s)
  static double estimateLandingLoadNewtons({
    required double bodyMassKg,
    required double deltaVVerticalMps,
    required double contactDurationSec,
  }) {
    if (contactDurationSec <= 0) {
      throw ArgumentError.value(
        contactDurationSec,
        'contactDurationSec',
        'Must be > 0 seconds',
      );
    }
    return bodyMassKg *
        (PitchConstants.gravityMps2 + (deltaVVerticalMps / contactDurationSec));
  }

  /// 8. Bat Swing Efficiency (%): (impactBatSpeed / maxBatSpeed) * 100.
  static double calculateSwingEfficiencyPct({
    required double impactBatSpeed,
    required double maxBatSpeed,
  }) {
    if (maxBatSpeed <= 0) return 0.0;
    return ((impactBatSpeed / maxBatSpeed) * 100.0).clamp(0.0, 100.0);
  }

  /// 9. DRS Parabolic Projection from post-bounce trajectory points to batting stumps plane (y = 20.12 m).
  /// Uses kinematic fit:
  ///   x(t) = x0 + vx*t
  ///   y(t) = y0 + vy*t
  ///   z(t) = z0 + vz*t - 0.5*g*t^2
  /// Evaluates ball center overlap against stump rectangle [-0.1143, +0.1143] x [0, 0.711].
  static DrsPrediction predictDrs({
    required Vec3 bouncePos,
    required Vec3 postBounceVelocity,
    required Vec3 impactPos,
    required BallType ballType,
    bool originalDecisionOut = true,
    BattingHand batterHand = BattingHand.right,
  }) {
    final radius = ballType.isTennis
        ? PitchConstants.tennisBallRadiusM
        : PitchConstants.leatherBallRadiusM;
    final diameter = radius * 2.0;

    // Classify pitching line (RHB: -X is outside off, +X is outside leg).
    final offSign = batterHand == BattingHand.right ? -1.0 : 1.0;
    final bounceRelativeOff = bouncePos.x * offSign;
    final DrsPitching pitching;
    if (bounceRelativeOff > PitchConstants.stumpHalfWidthM) {
      pitching = DrsPitching.outsideOff;
    } else if (bounceRelativeOff < -PitchConstants.stumpHalfWidthM) {
      pitching = DrsPitching.outsideLeg;
    } else {
      pitching = DrsPitching.inLine;
    }

    // Classify impact line.
    final impactRelativeOff = impactPos.x * offSign;
    final DrsImpact impact;
    if (impactRelativeOff > PitchConstants.stumpHalfWidthM) {
      impact = DrsImpact.outsideOff;
    } else if (impactRelativeOff < -PitchConstants.stumpHalfWidthM) {
      impact = DrsImpact.outsideLeg;
    } else {
      impact = DrsImpact.inLine;
    }

    // Project post-bounce trajectory to stumps plane y = 20.12 m.
    final vy = postBounceVelocity.y;
    if (vy <= 0.1) {
      return DrsPrediction(
        pitching: pitching,
        impact: impact,
        wickets: DrsWickets.missing,
        predictedStumpX: impactPos.x,
        predictedStumpZ: impactPos.z,
        overlapFraction: 0.0,
        originalDecisionOut: originalDecisionOut,
      );
    }

    final tToStumps = (PitchConstants.pitchLengthM - bouncePos.y) / vy;
    final predX = bouncePos.x + postBounceVelocity.x * tToStumps;
    final predZ = bouncePos.z +
        postBounceVelocity.z * tToStumps -
        0.5 * PitchConstants.gravityMps2 * tToStumps * tToStumps;

    // Horizontal & vertical overlap fraction relative to ball diameter.
    final horizEdgeInside =
        (PitchConstants.stumpHalfWidthM + radius) - predX.abs();
    final vertTopInside = (PitchConstants.stumpHeightM + radius) - predZ;
    final vertBottomInside = predZ + radius;
    final vertInside = math.min(vertTopInside, vertBottomInside);

    final horizFrac = (horizEdgeInside / diameter).clamp(0.0, 1.0);
    final vertFrac = (vertInside / diameter).clamp(0.0, 1.0);
    final overlap = math.min(horizFrac, vertFrac);

    final DrsWickets wickets;
    if (overlap >= 0.5) {
      wickets = DrsWickets.hitting;
    } else if (overlap > 0.0) {
      wickets = DrsWickets.umpiresCall;
    } else {
      wickets = DrsWickets.missing;
    }

    return DrsPrediction(
      pitching: pitching,
      impact: impact,
      wickets: wickets,
      predictedStumpX: predX,
      predictedStumpZ: math.max(0.0, predZ),
      overlapFraction: overlap,
      originalDecisionOut: originalDecisionOut,
    );
  }

  /// Generates realistic parabolic 3D trajectory points for rendering & DRS.
  static List<Vec3> buildTrajectoryPoints({
    required Vec3 releasePos,
    required Vec3 bouncePos,
    required Vec3 stumpPos,
    int preBounceSamples = 18,
    int postBounceSamples = 12,
    double swingLateralM = 0.0,
    double spinLateralM = 0.0,
  }) {
    final pts = <Vec3>[];
    for (var i = 0; i <= preBounceSamples; i++) {
      final t = i / preBounceSamples;
      final x = releasePos.x +
          (bouncePos.x - releasePos.x) * t +
          swingLateralM * math.sin(math.pi * t);
      final y = releasePos.y + (bouncePos.y - releasePos.y) * t;
      final arc = 0.35 * t * (1 - t);
      final z = releasePos.z + (bouncePos.z - releasePos.z) * t + arc;
      pts.add(Vec3(x, y, math.max(0.0, z)));
    }
    for (var i = 1; i <= postBounceSamples; i++) {
      final t = i / postBounceSamples;
      final x = bouncePos.x +
          (stumpPos.x - bouncePos.x) * t +
          spinLateralM * (t * t);
      final y = bouncePos.y + (stumpPos.y - bouncePos.y) * t;
      final rise = 0.22 * math.sin(math.pi * t * 0.72);
      final z = bouncePos.z + (stumpPos.z - bouncePos.z) * t + rise;
      pts.add(Vec3(x, y, math.max(0.0, z)));
    }
    return pts;
  }

  static double _magnitude(Vec3 v) =>
      math.sqrt(v.x * v.x + v.y * v.y + v.z * v.z);

  /// Classifies delivery length label based on bounce distance from striker's stumps.
  static String classifyLength(double bounceY) {
    final fromBatterStumps = PitchConstants.pitchLengthM - bounceY;
    if (fromBatterStumps <= 2.0) return 'Yorker';
    if (fromBatterStumps <= 4.5) return 'Full';
    if (fromBatterStumps <= 7.5) return 'Good';
    return 'Short';
  }

  /// Classifies delivery line relative to RHB stumps.
  static String classifyLine(double stumpX, {BattingHand hand = BattingHand.right}) {
    final rel = hand == BattingHand.right ? -stumpX : stumpX;
    if (rel > 0.32) return 'Wide Off';
    if (rel > 0.114) return 'Off';
    if (rel > -0.114) return 'Middle';
    if (rel > -0.32) return 'Leg';
    return 'Wide Leg';
  }
}

enum FrontKneeStatus { overCollapsed, optimal, tooStraight }
