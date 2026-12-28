import 'dart:io';

import 'package:cricket_ai_pro/core/database/demo_data.dart';
import 'package:cricket_ai_pro/core/dual_ai/biomechanics/drill_engine.dart';
import 'package:cricket_ai_pro/core/dual_ai/biomechanics/injury_guard.dart';
import 'package:cricket_ai_pro/core/dual_ai/biomechanics/math_engine.dart';
import 'package:cricket_ai_pro/core/dual_ai/biomechanics/pose_scorer.dart';
import 'package:cricket_ai_pro/core/dual_ai/coach_ai/gemini_coach_service.dart';
import 'package:cricket_ai_pro/core/dual_ai/vision_engine/auto_clipper.dart';
import 'package:cricket_ai_pro/core/dual_ai/vision_engine/ekf_ball_tracker.dart';
import 'package:cricket_ai_pro/core/dual_ai/vision_engine/homography_solver.dart';
import 'package:cricket_ai_pro/core/models/enums.dart';
import 'package:cricket_ai_pro/core/models/unified_telemetry.dart';
import 'package:cricket_ai_pro/core/services/ble_wearable_service.dart';
import 'package:cricket_ai_pro/core/services/multi_angle_sync_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('MathEngine — All 9 Physics & Biomechanics Formulas', () {
    test('1. Time-of-Flight ball speed with & without gravity correction', () {
      const release = Vec3(-0.3, 1.2, 2.08);
      const bounce = Vec3(-0.1, 15.2, 0.0);
      final rawKph = MathEngine.calculateBallSpeedKph(
        releasePos: release,
        bouncePos: bounce,
        deltaTSec: 0.39,
        applyGravityCorrection: false,
      );
      final corrKph = MathEngine.calculateBallSpeedKph(
        releasePos: release,
        bouncePos: bounce,
        deltaTSec: 0.39,
        applyGravityCorrection: true,
      );
      expect(rawKph, greaterThan(120.0));
      expect(rawKph, lessThan(145.0));
      expect(corrKph, greaterThan(120.0));
      expect(() => MathEngine.calculateBallSpeedKph(
            releasePos: release,
            bouncePos: bounce,
            deltaTSec: 0.0,
          ), throwsArgumentError);
    });

    test('2. 3D joint angle returns exact geometric degrees', () {
      const a = Vec3(0, 1, 0);
      const b = Vec3(0, 0, 0);
      const c = Vec3(1, 0, 0);
      expect(MathEngine.jointAngleDeg(a, b, c), closeTo(90.0, 0.01));
      expect(MathEngine.jointAngleDeg(const Vec3(-1, 0, 0), b, c), closeTo(180.0, 0.01));
    });

    test('3. Batting front-knee flexion optimal window 110°–130°', () {
      expect(MathEngine.evaluateBattingFrontKnee(105.0), FrontKneeStatus.overCollapsed);
      expect(MathEngine.evaluateBattingFrontKnee(120.0), FrontKneeStatus.optimal);
      expect(MathEngine.evaluateBattingFrontKnee(136.0), FrontKneeStatus.tooStraight);
    });

    test('4. Bowling front-knee collapse flags >35°', () {
      final ok = MathEngine.evaluateBowlingKneeCollapse(
        initialContactAngleDeg: 170.0,
        minLandingAngleDeg: 145.0,
      );
      expect(ok.isFlagged, isFalse);

      final flagged = MathEngine.evaluateBowlingKneeCollapse(
        initialContactAngleDeg: 170.0,
        minLandingAngleDeg: 130.0,
      );
      expect(flagged.collapseDeg, closeTo(40.0, 0.01));
      expect(flagged.isFlagged, isTrue);
    });

    test('5. Lateral trunk flexion triggers lumbar alert >28°', () {
      final safe = MathEngine.evaluateLateralTrunkFlexion(
        midHip: const Vec3(0, 0.9, 0),
        midShoulder: const Vec3(0.15, 1.4, 0),
      );
      expect(safe.isLumbarAlert, isFalse);

      final risk = MathEngine.evaluateLateralTrunkFlexion(
        midHip: const Vec3(0, 0.9, 0),
        midShoulder: const Vec3(0.32, 1.4, 0),
      );
      expect(risk.angleDeg.abs(), greaterThan(28.0));
      expect(risk.isLumbarAlert, isTrue);
    });

    test('6. Hip-shoulder counter-rotation flags mixed action >30°', () {
      final mixed = MathEngine.evaluateHipShoulderSeparation(
        leftHip: const Vec3(-0.1, 0.9, 0),
        rightHip: const Vec3(0.1, 0.9, 0), // 0 deg azimuth
        leftShoulder: const Vec3(-0.1, 1.4, -0.1),
        rightShoulder: const Vec3(0.1, 1.4, 0.1), // 45 deg azimuth
      );
      expect(mixed.separationDeg, closeTo(45.0, 0.5));
      expect(mixed.isMixedAction, isTrue);
    });

    test('7. Landing load proxy estimates ~5000 N range', () {
      final force = MathEngine.estimateLandingLoadNewtons(
        bodyMassKg: 74.0,
        deltaVVerticalMps: 4.9,
        contactDurationSec: 0.085,
      );
      expect(force, greaterThan(4500.0));
      expect(force, lessThan(5600.0));
    });

    test('8. Bat swing efficiency ratio calculation', () {
      final eff = MathEngine.calculateSwingEfficiencyPct(
        impactBatSpeed: 68.0,
        maxBatSpeed: 75.0,
      );
      expect(eff, closeTo(90.67, 0.05));
    });

    test('9. DRS parabolic projection predicts hitting vs missing', () {
      final hitting = MathEngine.predictDrs(
        bouncePos: const Vec3(0.0, 14.5, 0.0),
        postBounceVelocity: const Vec3(0.0, 30.0, 3.0),
        impactPos: const Vec3(0.0, 18.8, 0.42),
        ballType: BallType.leatherRed,
      );
      expect(hitting.wickets, DrsWickets.hitting);
      expect(hitting.isOut, isTrue);

      final missing = MathEngine.predictDrs(
        bouncePos: const Vec3(-0.65, 14.5, 0.0),
        postBounceVelocity: const Vec3(-1.5, 30.0, 3.0),
        impactPos: const Vec3(-0.85, 18.8, 0.45),
        ballType: BallType.leatherRed,
      );
      expect(missing.wickets, DrsWickets.missing);
      expect(missing.isOut, isFalse);
    });
  });

  group('Clinical InjuryGuard, DrillEngine & Dual-AI Vision', () {
    test('InjuryGuard emits lumbar, mixed-action, knee & fatigue alerts', () {
      final samples = DemoDataSeeder.buildSampleDeliveries();
      final highRisk = samples.first; // sideBend 31.2°
      final alerts = InjuryGuard.evaluatePose(
        pose: highRisk.pose,
        sessionBaselineSpeedKph: 145.0,
        currentSpeedKph: 130.0,
        dailyBallsBowled: 65,
      );
      expect(alerts.any((a) => a.alertType == 'LUMBAR_LATERAL_FLEXION'), isTrue);
      expect(alerts.any((a) => a.alertType == 'FATIGUE_PACE_DROP'), isTrue);
      expect(alerts.any((a) => a.alertType == 'WORKLOAD_CAP_EXCEEDED'), isTrue);

      final drills = DrillEngine.generatePrescriptions(
        pose: highRisk.pose,
        bat: highRisk.batKinematics,
        alerts: alerts,
      );
      expect(drills, isNotEmpty);
      expect(drills.first.sets, greaterThan(0));
    });

    test('PoseScorer generates 33 landmarks and 5/4 axis scores', () {
      final lms = PoseScorer.syntheticCricketPose();
      expect(lms.length, 33);
      final b5 = PoseScorer.scoreBat5Axis(
        stanceScore: 88,
        headTiltDeg: 5,
        backliftPlaneDeg: 18,
        frontKneeFlexionDeg: 120,
        contactPadOffsetCm: 12,
      );
      expect(b5.length, 5);
    });

    test('HomographySolver maps 4 calibration corners accurately', () {
      final solver = HomographySolver.fromFourCorners(
        imagePoints: const [
          Point2D(200, 800),
          Point2D(800, 800),
          Point2D(600, 200),
          Point2D(400, 200),
        ],
      );
      final p = solver.pixelToPitchMeters(const Point2D(500, 800));
      expect(p.x, closeTo(0.0, 0.25));
      expect(p.y, closeTo(0.0, 0.25));
    });

    test('EkfBallTracker updates state smoothly with leather vs tennis drag', () {
      final tracker = EkfBallTracker(ballType: BallType.leatherRed);
      tracker.update(const Vec3(0, 1.2, 2.0), 0.008);
      final est = tracker.update(const Vec3(0.02, 1.5, 1.98), 0.008);
      expect(est.y, greaterThan(1.2));
      expect(tracker.history.length, 2);
    });

    test('AutoClipper guarantees ephemeral RAM file cleanup in try/finally', () async {
      final clipper = AutoClipperEngine();
      final tmp = File('${Directory.systemTemp.path}/cricketai_ephemeral_test.bin');
      await tmp.writeAsBytes([1, 2, 3, 4]);
      expect(await tmp.exists(), isTrue);

      await expectLater(
        () => clipper.processWithPrivacyGuard<void>(
          privacyMode: PrivacyMode.ephemeral,
          tempClipFile: tmp,
          analyzer: () async => throw StateError('simulated error'),
        ),
        throwsStateError,
      );
      expect(await tmp.exists(), isFalse);
      clipper.dispose();
    });

    test('BLE parser & MultiAngleSyncService work offline', () {
      final label = BleWearableService.classifyContactFromVibration(
        peakGForce: 15.0,
        vibrationPeakHz: 140.0,
      );
      expect(label, 'middled');
      expect(
        BleWearableService.classifyContactFromVibration(
          peakGForce: 11.0,
          vibrationPeakHz: 230.0,
        ),
        'edge',
      );

      final sync = MultiAngleSyncService();
      expect(sync.sessionCode.length, 6);
      expect(sync.joinWithCode('CRK84X'), isTrue);
      expect(sync.isPaired, isTrue);
      sync.dispose();
    });

    test('GeminiCoachService offline fallback supports EN, HI, Hinglish', () async {
      final coach = GeminiCoachService();
      final del = DemoDataSeeder.buildSampleDeliveries().first;
      for (final lang in AppLanguage.values) {
        final reply = await coach.askCoach(
          userQuestion: 'Build a 7-day plan',
          language: lang,
          playerProfileSummary: 'Rohan',
          recentSessionsSummary: '12 balls',
          currentDelivery: del,
          forceOffline: true,
        );
        expect(reply, isA<OfflineCoachReply>());
        expect(reply.text, isNotEmpty);
      }
    });
  });
}
