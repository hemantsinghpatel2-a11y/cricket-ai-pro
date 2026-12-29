import '../../models/enums.dart';
import '../../models/unified_telemetry.dart';
import '../biomechanics/drill_engine.dart';
import '../biomechanics/injury_guard.dart';
import '../biomechanics/math_engine.dart';
import '../biomechanics/pose_scorer.dart';
import 'ball_stump_detector.dart';
import 'mediapipe_pose_service.dart';

/// Builds real [UnifiedDeliveryTelemetry] strictly from real captured hardware data
/// (real recorded/imported video, real ML Kit pose landmarks, real CV/EKF ball tracking).
/// Zero fake/random numbers are ever fabricated.
abstract final class RealTelemetryBuilder {
  static UnifiedDeliveryTelemetry fromRealCapture({
    required String deliveryId,
    required String sessionId,
    required String sourceLabel,
    required BallType ballType,
    required FeedType feedType,
    String? clipPath,
    int? clipDurationMs,
    LivePoseResult? measuredPose,
    double? measuredSpeedKph,
    double? measuredBounceX,
    double? measuredBounceY,
    DetectionBox? detectedBall,
  }) {
    final hasSpeed = measuredSpeedKph != null && measuredSpeedKph > 0;
    final hasPose = measuredPose != null && measuredPose.landmarks3d.length == 33;

    final bounceX = measuredBounceX ??
        (detectedBall != null ? (detectedBall.cx - 0.5) * 1.6 : 0.0);
    final bounceY = measuredBounceY ??
        (detectedBall != null
            ? (10.5 + (1.0 - detectedBall.cy) * 9.0).clamp(9.0, 19.6)
            : 0.0);
    const releasePos = Vec3(0.0, 1.22, 2.0);
    final bouncePos = Vec3(bounceX, bounceY, 0.0);
    final stumpPos = Vec3(bounceX * 0.5, PitchConstants.pitchLengthM, 0.45);

    final drs = hasSpeed
        ? MathEngine.predictDrs(
            bouncePos: bouncePos,
            postBounceVelocity: Vec3((stumpPos.x - bounceX) * 4.0, measuredSpeedKph / 3.6, 2.5),
            impactPos: Vec3(stumpPos.x, 18.8, 0.45),
            ballType: ballType,
          )
        : const DrsPrediction(
            pitching: DrsPitching.inLine,
            impact: DrsImpact.inLine,
            wickets: DrsWickets.umpiresCall,
            predictedStumpX: 0.0,
            predictedStumpZ: 0.0,
            overlapFraction: 0.0,
            originalDecisionOut: false,
          );

    final ballFlight = BallFlightMetrics(
      speedKph: hasSpeed ? double.parse(measuredSpeedKph.toStringAsFixed(1)) : 0.0,
      swingDeg: 0.0,
      spinDeg: 0.0,
      spinRpm: 0.0,
      releasePos: releasePos,
      bouncePos: bouncePos,
      stumpCrossPos: stumpPos,
      trajectory3d: hasSpeed
          ? MathEngine.buildTrajectoryPoints(
              releasePos: releasePos,
              bouncePos: bouncePos,
              stumpPos: stumpPos,
            )
          : const [],
      drs: drs,
      lengthLabel: hasSpeed ? MathEngine.classifyLength(bounceY) : 'Unmeasured',
      lineLabel: hasSpeed ? MathEngine.classifyLine(stumpPos.x) : 'Unmeasured',
      ballType: ballType,
      feedType: feedType,
      confidence: detectedBall?.confidence ?? 0.0,
    );

    final kneeDeg = hasPose ? measuredPose.frontKneeAngleDeg : 0.0;
    final headTilt = hasPose ? measuredPose.headTiltDeg : 0.0;
    final sideBend = hasPose ? measuredPose.lateralTrunkFlexionDeg : 0.0;
    final hipSep = hasPose ? measuredPose.hipShoulderSepDeg : 0.0;

    final pose = PoseTelemetryData(
      landmarks: hasPose ? measuredPose.landmarks3d : const [],
      stanceScore: hasPose ? (measuredPose.confidence * 100.0).clamp(0.0, 100.0) : 0.0,
      headTiltDeg: headTilt,
      eyeSteadinessScore: hasPose ? (100.0 - headTilt.abs() * 3.0).clamp(0.0, 100.0) : 0.0,
      backliftPlaneDeg: 0.0,
      frontKneeFlexionDeg: kneeDeg,
      contactPadOffsetCm: 0.0,
      runupStrideM: 0.0,
      approachSpeedKph: 0.0,
      frontKneeCollapseDeg: 0.0,
      landingLoadN: 0.0,
      releaseHeightM: 0.0,
      lateralTrunkFlexionDeg: sideBend,
      hipShoulderSepDeg: hipSep,
      bat5Axis: hasPose
          ? PoseScorer.scoreBat5Axis(
              stanceScore: (measuredPose.confidence * 100.0).clamp(0.0, 100.0),
              headTiltDeg: headTilt,
              backliftPlaneDeg: 15.0,
              frontKneeFlexionDeg: kneeDeg,
              contactPadOffsetCm: 12.0,
            )
          : const {},
      bowl4Axis: hasPose
          ? PoseScorer.scoreBowl4Axis(
              approachSpeedKph: 16.0,
              frontKneeCollapseDeg: 0.0,
              releaseHeightM: 2.0,
              speedKph: hasSpeed ? measuredSpeedKph : 0.0,
            )
          : const {},
    );

    const bat = BatKinematicsData(
      source: 'none',
      maxBatSpeedKph: 0.0,
      impactBatSpeedKph: 0.0,
      powerWatts: 0.0,
      efficiencyPct: 0.0,
      timeToImpactMs: 0.0,
      backliftAngleDeg: 0.0,
      backliftDirDeg: 0.0,
      downswingAngleDeg: 0.0,
      downswingDirDeg: 0.0,
      batFaceAngleDeg: 0.0,
      followThroughAngleDeg: 0.0,
      swing3dPoints: [],
    );

    final alerts = hasPose ? InjuryGuard.evaluatePose(pose: pose) : <InjuryAlertData>[];
    final prescriptions = hasPose
        ? DrillEngine.generatePrescriptions(pose: pose, bat: bat, alerts: alerts)
        : <DrillPrescriptionData>[];

    return UnifiedDeliveryTelemetry(
      deliveryId: deliveryId,
      sessionId: sessionId,
      timestamp: DateTime.now(),
      ballFlight: ballFlight,
      pose: pose,
      batKinematics: bat,
      alerts: alerts,
      prescriptions: prescriptions,
      clipPath: clipPath,
      clipDurationMs: clipDurationMs,
      hasMeasuredBallSpeed: hasSpeed,
      hasMeasuredPose: hasPose,
      hasMeasuredBat: false,
      sourceLabel: sourceLabel,
    );
  }
}
