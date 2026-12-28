import 'dart:convert';
import 'dart:math' as math;

import 'package:drift/drift.dart';

import '../dual_ai/biomechanics/drill_engine.dart';
import '../dual_ai/biomechanics/injury_guard.dart';
import '../dual_ai/biomechanics/math_engine.dart';
import '../dual_ai/biomechanics/pose_scorer.dart';
import '../models/enums.dart';
import '../models/unified_telemetry.dart';
import 'app_database.dart';

/// Generates rich, physics-accurate cricket demo data so every chart, radar,
/// DRS replay, 3D bat swing, challenge, and PDF export works immediately offline.
abstract final class DemoDataSeeder {
  static const String defaultUserId = 'player-rohan-001';
  static const String defaultSessionId = 'session-net-001';
  static const String defaultAcademyId = 'academy-apex-001';

  static Future<void> seedIfEmpty(AppDatabase db) async {
    final existing = await db.getUserById(defaultUserId);
    if (existing != null) return;

    await db.upsertUser(
      UsersCompanion.insert(
        id: defaultUserId,
        name: 'Rohan Kulkarni',
        role: PlayerRole.allRounder.label,
        battingHand: BattingHand.right.label,
        bowlingArm: BowlingArm.right.label,
        bowlingStyle: BowlingStyle.fastMedium.label,
        preferredBallType: BallType.leatherRed.name,
        bodyMassKg: const Value(74.0),
        language: const Value('en'),
        privacyMode: const Value('ephemeral'),
        subscriptionTier: const Value('proSolo'),
        streakCount: const Value(14),
      ),
    );

    await db.insertAcademy(
      AcademiesCompanion.insert(
        id: defaultAcademyId,
        name: 'Apex Pace & Batting Academy',
        ownerId: defaultUserId,
        planTier: SubscriptionTier.academyGrowth.name,
        memberLimit: 30,
      ),
    );

    await db.insertAcademyCredit(
      AcademyCreditsCompanion.insert(
        id: 'credit-apex-001',
        academyId: defaultAcademyId,
        clipsQuota: 10000,
        clipsUsed: const Value(3420),
        expiresAt: DateTime.now().add(const Duration(days: 248)),
      ),
    );

    await db.insertSession(
      SessionsCompanion.insert(
        id: defaultSessionId,
        userId: defaultUserId,
        academyId: const Value(defaultAcademyId),
        mode: SessionMode.fullTracking.name,
        feedType: FeedType.liveBowler.name,
        ballType: BallType.leatherRed.name,
        fps: const Value(120),
        tripodHeightM: const Value(1.55),
        tripodDistM: const Value(5.2),
        startedAt: Value(DateTime.now().subtract(const Duration(minutes: 42))),
      ),
    );

    final samples = buildSampleDeliveries();
    for (final s in samples) {
      await db.insertDelivery(
        DeliveriesCompanion.insert(
          id: s.deliveryId,
          sessionId: defaultSessionId,
          bowlerId: const Value(defaultUserId),
          batterId: const Value(defaultUserId),
          durationMs: const Value(3000),
          speedKph: s.ballFlight.speedKph,
          swingDeg: Value(s.ballFlight.swingDeg),
          spinDeg: Value(s.ballFlight.spinDeg),
          spinRpm: Value(s.ballFlight.spinRpm),
          releaseX: s.ballFlight.releasePos.x,
          releaseY: s.ballFlight.releasePos.y,
          releaseZ: s.ballFlight.releasePos.z,
          bounceX: s.ballFlight.bouncePos.x,
          bounceY: s.ballFlight.bouncePos.y,
          stumpX: s.ballFlight.stumpCrossPos.x,
          stumpY: s.ballFlight.stumpCrossPos.z,
          trajectory3dJson: Value(
            jsonEncode(s.ballFlight.trajectory3d.map((p) => p.toJson()).toList()),
          ),
          drsPitching: Value(s.ballFlight.drs.pitching.label),
          drsImpact: Value(s.ballFlight.drs.impact.label),
          drsWickets: Value(s.ballFlight.drs.wickets.label),
          shotType: Value(s.shotType),
          shotOutcome: Value(switch (s.contactQuality) {
            ContactQuality.middled => s.wagonDistPct > 0.85 ? '6' : '4',
            ContactQuality.edge => '0',
            ContactQuality.mistimed => '1',
            ContactQuality.leave => '•',
            ContactQuality.beaten => 'W',
          }),
          wagonAngleDeg: Value(s.wagonAngleDeg),
          wagonDistPct: Value(s.wagonDistPct),
          loftType: Value(s.wagonDistPct > 0.85 ? 'aerial' : 'ground'),
          footworkType: Value(
            s.ballFlight.lengthLabel == 'Short' ? 'backFoot' : 'frontFoot',
          ),
          shotIntent: Value(
            s.contactQuality == ContactQuality.leave ? 'defensive' : 'attacking',
          ),
          contactQuality: Value(s.contactQuality.name),
          confidenceScore: Value(s.ballFlight.confidence),
          createdAt: Value(s.timestamp),
        ),
      );

      await db.insertPose(
        PoseTelemetryTableCompanion.insert(
          id: 'pose-${s.deliveryId}',
          deliveryId: s.deliveryId,
          keypoints3dJson: Value(
            jsonEncode(s.pose.landmarks.map((l) => l.toJson()).toList()),
          ),
          stanceScore: s.pose.stanceScore,
          headTiltDeg: s.pose.headTiltDeg,
          eyeSteadinessScore: s.pose.eyeSteadinessScore,
          backliftPlaneDeg: s.pose.backliftPlaneDeg,
          frontKneeFlexionDeg: s.pose.frontKneeFlexionDeg,
          contactPadOffsetCm: s.pose.contactPadOffsetCm,
          runupStrideM: s.pose.runupStrideM,
          approachSpeedKph: s.pose.approachSpeedKph,
          frontKneeCollapseDeg: s.pose.frontKneeCollapseDeg,
          landingLoadNEst: s.pose.landingLoadN,
          releaseHeightM: s.pose.releaseHeightM,
          lateralTrunkFlexionDeg: s.pose.lateralTrunkFlexionDeg,
          hipShoulderSepDeg: s.pose.hipShoulderSepDeg,
          bat5AxisJson: Value(jsonEncode(s.pose.bat5Axis)),
          bowl4AxisJson: Value(jsonEncode(s.pose.bowl4Axis)),
        ),
      );

      await db.insertBatKinematics(
        BatKinematicsTableCompanion.insert(
          id: 'bat-${s.deliveryId}',
          deliveryId: s.deliveryId,
          source: Value(s.batKinematics.source),
          maxBatSpeedKph: s.batKinematics.maxBatSpeedKph,
          impactBatSpeedKph: s.batKinematics.impactBatSpeedKph,
          powerWatts: s.batKinematics.powerWatts,
          efficiencyPct: s.batKinematics.efficiencyPct,
          timeToImpactMs: s.batKinematics.timeToImpactMs,
          backliftAngleDeg: s.batKinematics.backliftAngleDeg,
          backliftDirDeg: s.batKinematics.backliftDirDeg,
          downswingAngleDeg: s.batKinematics.downswingAngleDeg,
          downswingDirDeg: s.batKinematics.downswingDirDeg,
          batFaceAngleDeg: s.batKinematics.batFaceAngleDeg,
          followThroughAngleDeg: s.batKinematics.followThroughAngleDeg,
          swing3dPointsJson: Value(
            jsonEncode(s.batKinematics.swing3dPoints.map((p) => p.toJson()).toList()),
          ),
        ),
      );

      for (var i = 0; i < s.alerts.length; i++) {
        final a = s.alerts[i];
        await db.insertAlert(
          InjuryAlertsCompanion.insert(
            id: 'alert-${s.deliveryId}-$i',
            deliveryId: s.deliveryId,
            userId: defaultUserId,
            alertType: a.alertType,
            severity: a.severity.label,
            measuredValue: a.measuredValue,
            thresholdValue: a.thresholdValue,
            message: a.message,
          ),
        );
      }

      for (var i = 0; i < s.prescriptions.length; i++) {
        final d = s.prescriptions[i];
        await db.insertDrill(
          DrillPrescriptionsCompanion.insert(
            id: 'drill-${s.deliveryId}-$i',
            deliveryId: s.deliveryId,
            userId: defaultUserId,
            rootCause: d.rootCause,
            consequence: d.consequence,
            drillName: d.drillName,
            sets: d.sets,
            reps: d.reps,
            category: d.category,
            videoUrl: d.videoUrl,
          ),
        );
      }
    }

    // Wearable demo events (200 Hz Wristband auto-tagging)
    for (var i = 0; i < 6; i++) {
      await db.insertWearableEvent(
        WearableEventsCompanion.insert(
          id: 'wearable-$i',
          sessionId: defaultSessionId,
          userId: defaultUserId,
          deviceType: WearableDeviceType.wristband200Hz.name,
          eventType: i.isEven ? 'delivery_release' : 'shot_drive',
          timestampMs: i * 18000,
          wristSpeedDps: Value(1180.0 + i * 45.0),
          peakGForce: Value(14.2 + i * 1.1),
          contactLabel: Value(i == 3 ? 'edge' : 'middled'),
          gymLoadRpe: Value(7.0 + (i % 3) * 0.5),
        ),
      );
    }

    // Skill attempts
    await db.insertSkillAttempt(
      SkillAttemptsCompanion.insert(
        id: 'skill-att-1',
        userId: defaultUserId,
        skillId: 'mcgrath_metronome',
        consecutiveHits: 5,
        targetHits: const Value(6),
        passed: const Value(false),
        bestAccuracyCm: 4.8,
      ),
    );
    await db.insertSkillAttempt(
      SkillAttemptsCompanion.insert(
        id: 'skill-att-2',
        userId: defaultUserId,
        skillId: 'malinga_blockhole',
        consecutiveHits: 6,
        targetHits: const Value(6),
        passed: const Value(true),
        bestAccuracyCm: 3.1,
      ),
    );

    // Welcome AI Coach message
    await db.insertCoachMessage(
      AiCoachMessagesCompanion.insert(
        id: 'msg-welcome',
        userId: defaultUserId,
        sessionId: const Value(defaultSessionId),
        role: 'assistant',
        content:
            'Welcome back, Rohan! I analyzed your last 12 net deliveries (peak 134.8 km/h, '
            'bat efficiency 88%). Notice one high lumbar side-bend alert (31.2°) — ask me for '
            'a quick corrective drill or a 7-day plan in English, Hindi, or Hinglish.',
        language: const Value('en'),
      ),
    );
  }

  static List<Swing3dPoint> buildSampleSwing3d({double maxSpeedKph = 76.0}) {
    final pts = <Swing3dPoint>[];
    const total = 48;
    for (var i = 0; i < total; i++) {
      final u = i / (total - 1);
      final String phase;
      if (u < 0.30) {
        phase = 'backlift';
      } else if (u < 0.58) {
        phase = 'downswing';
      } else if (u < 0.64) {
        phase = 'impact';
      } else {
        phase = 'follow_through';
      }
      final theta = -1.2 + u * 3.1;
      final handle = Vec3(
        0.15 * math.sin(theta * 0.7),
        0.95 - 0.18 * math.cos(theta),
        0.12 * u,
      );
      final tip = Vec3(
        handle.x - 0.35 * math.cos(theta),
        handle.y + 0.78 * math.sin(theta - 0.45),
        handle.z + 0.68 * math.cos(theta - 0.8),
      );
      pts.add(Swing3dPoint(tip: tip, handle: handle, phase: phase, tMs: u * 420.0));
    }
    return pts;
  }

  static List<UnifiedDeliveryTelemetry> buildSampleDeliveries() {
    final specs = <({
      String id,
      double speed,
      double swing,
      double spin,
      double rpm,
      double bx,
      double by,
      double sx,
      double sz,
      double sideBend,
      double hipSep,
      double kneeFlex,
      double kneeCollapse,
      double maxBat,
      double impactBat,
      String shot,
      double wagonAngle,
      double wagonDist,
      ContactQuality quality,
    })>[
      (
        id: 'del-001',
        speed: 134.8,
        swing: 1.8,
        spin: 0.4,
        rpm: 1180,
        bx: -0.18,
        by: 14.2,
        sx: -0.05,
        sz: 0.54,
        sideBend: 31.2,
        hipSep: 26.0,
        kneeFlex: 118.0,
        kneeCollapse: 29.0,
        maxBat: 76.4,
        impactBat: 69.5,
        shot: 'Cover Drive',
        wagonAngle: 44,
        wagonDist: 0.82,
        quality: ContactQuality.middled,
      ),
      (
        id: 'del-002',
        speed: 131.2,
        swing: -1.4,
        spin: 0.6,
        rpm: 1210,
        bx: -0.26,
        by: 16.4,
        sx: -0.14,
        sz: 0.42,
        sideBend: 24.5,
        hipSep: 33.8,
        kneeFlex: 122.0,
        kneeCollapse: 38.2,
        maxBat: 72.1,
        impactBat: 62.4,
        shot: 'Straight Drive',
        wagonAngle: 8,
        wagonDist: 0.90,
        quality: ContactQuality.middled,
      ),
      (
        id: 'del-003',
        speed: 128.4,
        swing: 1.1,
        spin: 0.3,
        rpm: 1090,
        bx: -0.06,
        by: 18.6,
        sx: 0.02,
        sz: 0.14,
        sideBend: 22.0,
        hipSep: 22.0,
        kneeFlex: 115.0,
        kneeCollapse: 21.0,
        maxBat: 64.0,
        impactBat: 57.6,
        shot: 'Block / Defend',
        wagonAngle: 20,
        wagonDist: 0.25,
        quality: ContactQuality.leave,
      ),
      (
        id: 'del-004',
        speed: 133.5,
        swing: 0.7,
        spin: 0.5,
        rpm: 1240,
        bx: 0.08,
        by: 11.4,
        sx: 0.11,
        sz: 0.88,
        sideBend: 26.2,
        hipSep: 24.5,
        kneeFlex: 134.0,
        kneeCollapse: 24.0,
        maxBat: 81.2,
        impactBat: 71.8,
        shot: 'Pull Shot',
        wagonAngle: 286,
        wagonDist: 0.94,
        quality: ContactQuality.middled,
      ),
      (
        id: 'del-005',
        speed: 129.6,
        swing: -2.1,
        spin: 0.8,
        rpm: 1320,
        bx: -0.32,
        by: 13.8,
        sx: -0.22,
        sz: 0.59,
        sideBend: 25.4,
        hipSep: 21.2,
        kneeFlex: 104.0,
        kneeCollapse: 27.0,
        maxBat: 74.0,
        impactBat: 54.0,
        shot: 'Square Cut',
        wagonAngle: 92,
        wagonDist: 0.62,
        quality: ContactQuality.edge,
      ),
      (
        id: 'del-006',
        speed: 132.1,
        swing: 1.5,
        spin: 0.2,
        rpm: 1150,
        bx: 0.12,
        by: 15.8,
        sx: 0.04,
        sz: 0.36,
        sideBend: 20.8,
        hipSep: 19.8,
        kneeFlex: 121.0,
        kneeCollapse: 18.0,
        maxBat: 75.5,
        impactBat: 67.9,
        shot: 'Flick / On-Drive',
        wagonAngle: 325,
        wagonDist: 0.78,
        quality: ContactQuality.middled,
      ),
      (
        id: 'del-007',
        speed: 130.5,
        swing: 0.9,
        spin: 0.5,
        rpm: 1110,
        bx: -0.14,
        by: 17.1,
        sx: -0.02,
        sz: 0.31,
        sideBend: 23.0,
        hipSep: 20.0,
        kneeFlex: 120.0,
        kneeCollapse: 22.0,
        maxBat: 71.0,
        impactBat: 64.6,
        shot: 'Off Drive',
        wagonAngle: 28,
        wagonDist: 0.74,
        quality: ContactQuality.middled,
      ),
      (
        id: 'del-008',
        speed: 121.8,
        swing: -0.8,
        spin: 3.4,
        rpm: 1890,
        bx: -0.22,
        by: 15.2,
        sx: 0.06,
        sz: 0.49,
        sideBend: 18.2,
        hipSep: 17.5,
        kneeFlex: 124.0,
        kneeCollapse: 14.0,
        maxBat: 69.2,
        impactBat: 58.1,
        shot: 'Sweep',
        wagonAngle: 262,
        wagonDist: 0.68,
        quality: ContactQuality.mistimed,
      ),
      (
        id: 'del-009',
        speed: 135.2,
        swing: 2.2,
        spin: 0.4,
        rpm: 1290,
        bx: -0.16,
        by: 19.0,
        sx: -0.03,
        sz: 0.08,
        sideBend: 27.1,
        hipSep: 25.0,
        kneeFlex: 117.0,
        kneeCollapse: 20.0,
        maxBat: 68.8,
        impactBat: 60.5,
        shot: 'Yorker Dig',
        wagonAngle: 12,
        wagonDist: 0.42,
        quality: ContactQuality.beaten,
      ),
      (
        id: 'del-010',
        speed: 127.4,
        swing: -1.6,
        spin: 0.7,
        rpm: 1160,
        bx: -0.28,
        by: 12.1,
        sx: -0.18,
        sz: 0.76,
        sideBend: 24.1,
        hipSep: 22.8,
        kneeFlex: 126.0,
        kneeCollapse: 19.5,
        maxBat: 77.6,
        impactBat: 68.2,
        shot: 'Upper Cut',
        wagonAngle: 128,
        wagonDist: 0.88,
        quality: ContactQuality.middled,
      ),
      (
        id: 'del-011',
        speed: 130.9,
        swing: 0.6,
        spin: 0.5,
        rpm: 1200,
        bx: 0.04,
        by: 14.9,
        sx: 0.01,
        sz: 0.45,
        sideBend: 21.5,
        hipSep: 18.2,
        kneeFlex: 119.0,
        kneeCollapse: 17.5,
        maxBat: 73.8,
        impactBat: 67.1,
        shot: 'Straight Drive',
        wagonAngle: 356,
        wagonDist: 0.80,
        quality: ContactQuality.middled,
      ),
      (
        id: 'del-012',
        speed: 126.3,
        swing: -1.1,
        spin: 2.9,
        rpm: 1740,
        bx: 0.18,
        by: 16.6,
        sx: -0.09,
        sz: 0.51,
        sideBend: 19.4,
        hipSep: 16.9,
        kneeFlex: 123.0,
        kneeCollapse: 15.2,
        maxBat: 70.5,
        impactBat: 61.9,
        shot: 'Lofted Extra Cover',
        wagonAngle: 58,
        wagonDist: 0.92,
        quality: ContactQuality.middled,
      ),
    ];

    final now = DateTime.now();
    return specs.asMap().entries.map((entry) {
      final idx = entry.key;
      final d = entry.value;
      final releasePos = const Vec3(-0.34, 1.22, 2.08);
      final bouncePos = Vec3(d.bx, d.by, 0.0);
      final stumpPos = Vec3(d.sx, PitchConstants.pitchLengthM, d.sz);
      final traj = MathEngine.buildTrajectoryPoints(
        releasePos: releasePos,
        bouncePos: bouncePos,
        stumpPos: stumpPos,
        swingLateralM: d.swing * 0.06,
        spinLateralM: d.spin * 0.03,
      );
      final drs = MathEngine.predictDrs(
        bouncePos: bouncePos,
        postBounceVelocity: Vec3((d.sx - d.bx) * 4.5, 29.5, 3.2),
        impactPos: Vec3(d.sx, 18.9, d.sz),
        ballType: BallType.leatherRed,
      );
      final eff = MathEngine.calculateSwingEfficiencyPct(
        impactBatSpeed: d.impactBat,
        maxBatSpeed: d.maxBat,
      );
      final landingLoad = MathEngine.estimateLandingLoadNewtons(
        bodyMassKg: 74.0,
        deltaVVerticalMps: 4.9,
        contactDurationSec: 0.085,
      );
      final bat5 = PoseScorer.scoreBat5Axis(
        stanceScore: 84.0 + (idx % 3) * 3.0,
        headTiltDeg: 6.2 + (idx % 4) * 1.6,
        backliftPlaneDeg: 18.5 + (idx % 3) * 2.2,
        frontKneeFlexionDeg: d.kneeFlex,
        contactPadOffsetCm: 13.5,
      );
      final bowl4 = PoseScorer.scoreBowl4Axis(
        approachSpeedKph: 18.5 + (idx % 3) * 0.9,
        frontKneeCollapseDeg: d.kneeCollapse,
        releaseHeightM: 2.08,
        speedKph: d.speed,
      );
      final pose = PoseTelemetryData(
        landmarks: PoseScorer.syntheticCricketPose(
          sideBendDeg: d.sideBend,
          kneeFlexDeg: d.kneeFlex,
          bowlingAction: idx.isEven,
        ),
        stanceScore: 86.0,
        headTiltDeg: 6.2 + (idx % 4) * 1.6,
        eyeSteadinessScore: 88.0,
        backliftPlaneDeg: 18.5,
        frontKneeFlexionDeg: d.kneeFlex,
        contactPadOffsetCm: 13.5,
        runupStrideM: 1.92,
        approachSpeedKph: 19.4,
        frontKneeCollapseDeg: d.kneeCollapse,
        landingLoadN: landingLoad,
        releaseHeightM: 2.08,
        lateralTrunkFlexionDeg: d.sideBend,
        hipShoulderSepDeg: d.hipSep,
        bat5Axis: bat5,
        bowl4Axis: bowl4,
      );
      final bat = BatKinematicsData(
        source: idx.isEven ? 'ble_sensor' : 'phone_cv',
        maxBatSpeedKph: d.maxBat,
        impactBatSpeedKph: d.impactBat,
        powerWatts: 1120.0 + d.impactBat * 14.5,
        efficiencyPct: eff,
        timeToImpactMs: 148.0 + (idx % 5) * 6.0,
        backliftAngleDeg: 118.0 + (idx % 4) * 4.0,
        backliftDirDeg: 22.0 + (idx % 3) * 5.0,
        downswingAngleDeg: 132.0 + (idx % 4) * 3.5,
        downswingDirDeg: 4.5 - (idx % 3) * 2.0,
        batFaceAngleDeg: idx.isEven ? 6.5 : -3.2,
        followThroughAngleDeg: 108.0 + (idx % 4) * 5.5,
        swing3dPoints: buildSampleSwing3d(maxSpeedKph: d.maxBat),
      );
      final alerts = InjuryGuard.evaluatePose(
        pose: pose,
        sessionBaselineSpeedKph: 134.8,
        currentSpeedKph: d.speed,
        dailyBallsBowled: 28 + idx,
      );
      final prescriptions = DrillEngine.generatePrescriptions(
        pose: pose,
        bat: bat,
        alerts: alerts,
      );

      return UnifiedDeliveryTelemetry(
        deliveryId: d.id,
        sessionId: defaultSessionId,
        timestamp: now.subtract(Duration(minutes: (specs.length - idx) * 2)),
        ballFlight: BallFlightMetrics(
          speedKph: d.speed,
          swingDeg: d.swing,
          spinDeg: d.spin,
          spinRpm: d.rpm,
          releasePos: releasePos,
          bouncePos: bouncePos,
          stumpCrossPos: stumpPos,
          trajectory3d: traj,
          drs: drs,
          lengthLabel: MathEngine.classifyLength(d.by),
          lineLabel: MathEngine.classifyLine(d.sx),
          ballType: BallType.leatherRed,
          feedType: FeedType.liveBowler,
          confidence: 0.94,
        ),
        pose: pose,
        batKinematics: bat,
        alerts: alerts,
        prescriptions: prescriptions,
        shotType: d.shot,
        contactQuality: d.quality,
        wagonAngleDeg: d.wagonAngle,
        wagonDistPct: d.wagonDist,
      );
    }).toList();
  }
}
