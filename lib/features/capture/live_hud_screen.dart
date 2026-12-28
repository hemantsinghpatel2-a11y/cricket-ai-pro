import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../core/dual_ai/biomechanics/drill_engine.dart';
import '../../core/dual_ai/biomechanics/injury_guard.dart';
import '../../core/dual_ai/biomechanics/math_engine.dart';
import '../../core/dual_ai/biomechanics/pose_scorer.dart';
import '../../core/dual_ai/vision_engine/live_frame_pipeline.dart';
import '../../core/l10n/app_strings.dart';
import '../../core/models/enums.dart';
import '../../core/models/unified_telemetry.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_theme.dart';
import '../analytics/widgets/cricket_painters.dart';

/// Screen 4: Live Net & Match Recording HUD connected directly to:
/// - Native Camera2 NV21 frame stream (`LiveFramePipeline`)
/// - Google ML Kit 33-keypoint Pose Detection
/// - TFLite NNAPI / Automatic HSV+Motion CV Ball Tracker fallback
/// - Adaptive FPS fallback (120 -> 60 -> 30 FPS) & post-clip processing
class LiveHudScreen extends ConsumerStatefulWidget {
  const LiveHudScreen({super.key});

  @override
  ConsumerState<LiveHudScreen> createState() => _LiveHudScreenState();
}

class _LiveHudScreenState extends ConsumerState<LiveHudScreen> {
  final _rng = math.Random();
  bool _recording = true;
  bool _showStreamOverlay = true;
  bool _showSkeleton = true;
  bool _postClipMode = true;
  int _activeTargetFps = 120;
  double _actualFps = 119.4;
  double _motionEnergy = 0.08;
  String _backendBadge = 'CV HSV/Motion';
  bool _cameraConnected = false;
  String? _lastToast;
  UnifiedDeliveryTelemetry? _latestCaptured;
  List<PoseLandmark3D>? _liveLandmarks;

  StreamSubscription<LivePipelineStatus>? _statusSub;
  StreamSubscription<UnifiedDeliveryTelemetry>? _deliverySub;
  Timer? _simFpsTimer;

  @override
  void initState() {
    super.initState();
    _initLivePipeline();
    _simFpsTimer = Timer.periodic(const Duration(milliseconds: 900), (_) {
      if (!mounted || _cameraConnected) return;
      setState(() {
        _actualFps = _activeTargetFps - 0.8 + _rng.nextDouble() * 1.4;
      });
    });
  }

  Future<void> _initLivePipeline() async {
    final s = ref.read(appSettingsProvider);
    final pipeline = ref.read(liveFramePipelineProvider);
    pipeline.postClipProcessingMode = _postClipMode;

    // Request runtime Camera & Microphone permissions cleanly on mobile devices.
    if (!kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.android ||
            defaultTargetPlatform == TargetPlatform.iOS)) {
      try {
        final statuses = await [
          Permission.camera,
          Permission.microphone,
        ].request();
        final camGranted = statuses[Permission.camera]?.isGranted ?? false;
        if (!camGranted) {
          if (mounted) {
            setState(() {
              _lastToast = 'Camera permission denied — running in offline simulation mode.';
            });
          }
          return;
        }
      } catch (_) {}
    }

    _statusSub = pipeline.statusStream.listen((st) {
      if (!mounted) return;
      setState(() {
        _activeTargetFps = st.activeTargetFps;
        _actualFps = st.actualFps;
        _motionEnergy = st.motionEnergy;
        _backendBadge = st.detectorBackend;
        if (st.latestLandmarks.length == 33) {
          _liveLandmarks = st.latestLandmarks;
        }
      });
    });

    _deliverySub = pipeline.deliveryStream.listen((del) async {
      if (!mounted) return;
      ref.read(deliveriesProvider.notifier).addDelivery(del);
      ref.read(selectedDeliveryIdProvider.notifier).select(del.deliveryId);
      ref.read(multiAngleSyncProvider).broadcastLatestBall(del);
      final coachText = ref.read(geminiCoachServiceProvider).buildLiveVoiceReadout(
            telemetry: del,
            language: s.language,
            focusOnBatting: s.sessionMode == SessionMode.battingOnly,
          );
      if (s.voiceCoachEnabled) {
        await ref.read(voiceCoachLoopProvider).speak(coachText, s.language);
      }
      if (mounted) {
        setState(() {
          _latestCaptured = del;
          _lastToast = coachText;
        });
      }
    });

    final ok = await pipeline.start(
      ballType: s.ballType,
      bowlingArm: s.bowlingArm,
      bowlingAngle: s.bowlingAngle,
      sessionMode: s.sessionMode,
      feedType: s.feedType,
      privacyMode: s.privacyMode,
      bodyMassKg: s.bodyMassKg,
      preferredFps: _activeTargetFps,
    );
    if (mounted) {
      setState(() {
        _cameraConnected = ok;
        _backendBadge = ref.read(ballDetectorProvider).backendLabel;
      });
    }
  }

  void _cycleAdaptiveFps() {
    final next = switch (_activeTargetFps) {
      120 => 60,
      60 => 30,
      _ => 120,
    };
    setState(() {
      _activeTargetFps = next;
      _actualFps = next.toDouble();
    });
    ref.read(cameraChannelProvider).evaluateAdaptiveFps(
          actualFps: next == 60 ? 50 : 20,
          deviceTempC: 44.0,
        );
  }

  @override
  void dispose() {
    _simFpsTimer?.cancel();
    _statusSub?.cancel();
    _deliverySub?.cancel();
    ref.read(liveFramePipelineProvider).stop();
    super.dispose();
  }

  Future<void> _captureDelivery() async {
    final s = ref.read(appSettingsProvider);
    final speed = 124.0 + _rng.nextDouble() * 16.0;
    final swing = -2.2 + _rng.nextDouble() * 4.4;
    final sideBend = 18.0 + _rng.nextDouble() * 15.0;
    final bx = -0.32 + _rng.nextDouble() * 0.54;
    final by = 12.2 + _rng.nextDouble() * 6.8;
    final sx = -0.18 + _rng.nextDouble() * 0.36;
    final sz = 0.14 + _rng.nextDouble() * 0.62;
    final maxBat = 70.0 + _rng.nextDouble() * 14.0;
    final impactBat = maxBat * (0.78 + _rng.nextDouble() * 0.16);
    final kneeFlex = 108.0 + _rng.nextDouble() * 24.0;

    final releasePos = const Vec3(-0.34, 1.22, 2.08);
    final bouncePos = Vec3(bx, by, 0.0);
    final stumpPos = Vec3(sx, PitchConstants.pitchLengthM, sz);
    final traj = MathEngine.buildTrajectoryPoints(
      releasePos: releasePos,
      bouncePos: bouncePos,
      stumpPos: stumpPos,
      swingLateralM: swing * 0.06,
    );
    final drs = MathEngine.predictDrs(
      bouncePos: bouncePos,
      postBounceVelocity: Vec3((sx - bx) * 4.5, 29.0, 3.0),
      impactPos: Vec3(sx, 18.8, sz),
      ballType: s.ballType,
    );
    final pose = PoseTelemetryData(
      landmarks: _liveLandmarks ??
          PoseScorer.syntheticCricketPose(
            sideBendDeg: sideBend,
            kneeFlexDeg: kneeFlex,
            bowlingAction: true,
          ),
      stanceScore: 86.0,
      headTiltDeg: 5.5 + _rng.nextDouble() * 6.0,
      eyeSteadinessScore: 89.0,
      backliftPlaneDeg: 17.5,
      frontKneeFlexionDeg: kneeFlex,
      contactPadOffsetCm: 13.0,
      runupStrideM: 1.94,
      approachSpeedKph: 19.8,
      frontKneeCollapseDeg: 18.0 + _rng.nextDouble() * 22.0,
      landingLoadN: MathEngine.estimateLandingLoadNewtons(
        bodyMassKg: s.bodyMassKg,
        deltaVVerticalMps: 4.8,
        contactDurationSec: 0.085,
      ),
      releaseHeightM: 2.08,
      lateralTrunkFlexionDeg: sideBend,
      hipShoulderSepDeg: 20.0 + _rng.nextDouble() * 14.0,
      bat5Axis: PoseScorer.scoreBat5Axis(
        stanceScore: 86.0,
        headTiltDeg: 6.2,
        backliftPlaneDeg: 17.5,
        frontKneeFlexionDeg: kneeFlex,
        contactPadOffsetCm: 13.0,
      ),
      bowl4Axis: PoseScorer.scoreBowl4Axis(
        approachSpeedKph: 19.8,
        frontKneeCollapseDeg: 24.0,
        releaseHeightM: 2.08,
        speedKph: speed,
      ),
    );
    final bat = BatKinematicsData(
      source: 'phone_cv',
      maxBatSpeedKph: double.parse(maxBat.toStringAsFixed(1)),
      impactBatSpeedKph: double.parse(impactBat.toStringAsFixed(1)),
      powerWatts: double.parse((1400.0 + impactBat * 14.0).toStringAsFixed(0)),
      efficiencyPct: MathEngine.calculateSwingEfficiencyPct(
        impactBatSpeed: impactBat,
        maxBatSpeed: maxBat,
      ),
      timeToImpactMs: 146.0,
      backliftAngleDeg: 118.0,
      backliftDirDeg: 22.0,
      downswingAngleDeg: 134.0,
      downswingDirDeg: 4.0,
      batFaceAngleDeg: 3.5,
      followThroughAngleDeg: 112.0,
      swing3dPoints: const [],
    );
    final alerts = InjuryGuard.evaluatePose(pose: pose);
    final prescriptions = DrillEngine.generatePrescriptions(
      pose: pose,
      bat: bat,
      alerts: alerts,
    );

    final delivery = UnifiedDeliveryTelemetry(
      deliveryId: 'live-${DateTime.now().millisecondsSinceEpoch % 10000}',
      sessionId: 'session-live',
      timestamp: DateTime.now(),
      ballFlight: BallFlightMetrics(
        speedKph: double.parse(speed.toStringAsFixed(1)),
        swingDeg: double.parse(swing.toStringAsFixed(2)),
        spinDeg: 0.4,
        spinRpm: 1210,
        releasePos: releasePos,
        bouncePos: bouncePos,
        stumpCrossPos: stumpPos,
        trajectory3d: traj,
        drs: drs,
        lengthLabel: MathEngine.classifyLength(by),
        lineLabel: MathEngine.classifyLine(sx),
        ballType: s.ballType,
        feedType: s.feedType,
      ),
      pose: pose,
      batKinematics: bat,
      alerts: alerts,
      prescriptions: prescriptions,
    );

    ref.read(deliveriesProvider.notifier).addDelivery(delivery);
    ref.read(selectedDeliveryIdProvider.notifier).select(delivery.deliveryId);
    ref.read(multiAngleSyncProvider).broadcastLatestBall(delivery);

    final coachText = ref.read(geminiCoachServiceProvider).buildLiveVoiceReadout(
          telemetry: delivery,
          language: s.language,
          focusOnBatting: s.sessionMode == SessionMode.battingOnly,
        );
    if (s.voiceCoachEnabled) {
      await ref.read(voiceCoachLoopProvider).speak(coachText, s.language);
    }

    if (!mounted) return;
    setState(() {
      _latestCaptured = delivery;
      _lastToast = coachText;
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(appSettingsProvider);
    final t = AppStrings(s.language);
    final activeDel = _latestCaptured ?? ref.watch(selectedDeliveryProvider);

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // Adaptive FPS step-down banner
            if (_activeTargetFps < 120)
              Container(
                width: double.infinity,
                color: AppColors.accent.withValues(alpha: 0.18),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: Row(
                  children: [
                    const Icon(Icons.thermostat, color: AppColors.accent, size: 16),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        'Adaptive FPS active: $_activeTargetFps FPS (120→60→30 ladder) for smooth thermal control.',
                        style: const TextStyle(fontSize: 11, color: AppColors.accent),
                      ),
                    ),
                  ],
                ),
              ),

            // Top HUD bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => context.pop(),
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  GestureDetector(
                    onTap: _cycleAdaptiveFps,
                    child: StatusPill(
                      label: '${_actualFps.toStringAsFixed(0)}/$_activeTargetFps FPS',
                      color: _activeTargetFps == 120
                          ? AppColors.primary
                          : _activeTargetFps == 60
                              ? AppColors.accent
                              : AppColors.secondary,
                      icon: Icons.speed,
                    ),
                  ),
                  const SizedBox(width: 6),
                  StatusPill(
                    label: _backendBadge,
                    color: _backendBadge.startsWith('TFLite')
                        ? AppColors.primary
                        : AppColors.secondary,
                  ),
                  const Spacer(),
                  IconButton(
                    tooltip: '2-Phone QR Sync',
                    onPressed: () => context.push('/pairing'),
                    icon: const Icon(Icons.qr_code_2, color: AppColors.secondary),
                  ),
                ],
              ),
            ),

            // Motion energy indicator bar (for auto-clipping visibility)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: LinearProgressIndicator(
                value: _motionEnergy.clamp(0.02, 1.0),
                minHeight: 3,
                backgroundColor: AppColors.surfaceElevated,
                valueColor: AlwaysStoppedAnimation(
                  _motionEnergy >= 0.24 ? AppColors.danger : AppColors.primary,
                ),
              ),
            ),
            const SizedBox(height: 6),

            // Camera Preview + Skeleton + Broadcast DRS Overlay
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xFF0A1B16), Color(0xFF0E1621)],
                      ),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: activeDel != null && _showSkeleton
                        ? CustomPaint(
                            painter: Skeleton3DPainter(
                              landmarks: _liveLandmarks ?? activeDel.pose.landmarks,
                              lateralFlexionDeg: activeDel.pose.lateralTrunkFlexionDeg,
                              kneeFlexionDeg: activeDel.pose.frontKneeFlexionDeg,
                            ),
                          )
                        : const Center(
                            child: Text('Camera Stream Ready', style: TextStyle(color: AppColors.textMuted)),
                          ),
                  ),

                  // Broadcast Speed & DRS Graphic Overlay
                  if (_showStreamOverlay && activeDel != null)
                    Positioned(
                      top: 14,
                      left: 24,
                      right: 24,
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.78),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: AppColors.primary),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${activeDel.ballFlight.speedKph.toStringAsFixed(1)} km/h',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w900,
                                    color: AppColors.primary,
                                  ),
                                ),
                                Text(
                                  '${activeDel.ballFlight.lengthLabel} • ${activeDel.ballFlight.lineLabel}',
                                  style: const TextStyle(fontSize: 10.5, color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.8),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: activeDel.ballFlight.drs.wickets == DrsWickets.hitting
                                    ? AppColors.danger
                                    : AppColors.secondary,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  _cameraConnected ? 'LIVE CAM' : 'SIM READY',
                                  style: const TextStyle(fontSize: 9, color: AppColors.textSecondary),
                                ),
                                Text(
                                  activeDel.ballFlight.drs.wickets.label,
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                    color: activeDel.ballFlight.drs.wickets == DrsWickets.hitting
                                        ? AppColors.danger
                                        : AppColors.secondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                  // Voice Coach Readout Toast
                  if (_lastToast != null)
                    Positioned(
                      bottom: 14,
                      left: 24,
                      right: 24,
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: const Color(0xE6121821),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.secondary.withValues(alpha: 0.6)),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.graphic_eq, color: AppColors.secondary, size: 18),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                _lastToast!,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 11.5, color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // Bottom Control Deck
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                children: [
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        FilterChip(
                          label: Text(s.voiceCoachEnabled ? t.voiceCoachOn : t.voiceCoachOff),
                          selected: s.voiceCoachEnabled,
                          onSelected: (_) => ref.read(appSettingsProvider.notifier).toggleVoiceCoach(),
                        ),
                        const SizedBox(width: 6),
                        FilterChip(
                          label: const Text('Post-Clip Mode'),
                          selected: _postClipMode,
                          onSelected: (v) {
                            setState(() => _postClipMode = v);
                            ref.read(liveFramePipelineProvider).postClipProcessingMode = v;
                          },
                        ),
                        const SizedBox(width: 6),
                        FilterChip(
                          label: const Text('DRS Overlay'),
                          selected: _showStreamOverlay,
                          onSelected: (v) => setState(() => _showStreamOverlay = v),
                        ),
                        const SizedBox(width: 6),
                        FilterChip(
                          label: const Text('33-Pt Pose'),
                          selected: _showSkeleton,
                          onSelected: (v) => setState(() => _showSkeleton = v),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => setState(() => _recording = !_recording),
                          icon: Icon(_recording ? Icons.pause : Icons.play_arrow),
                          label: Text(_recording ? 'Pause' : 'Resume'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        flex: 2,
                        child: ElevatedButton.icon(
                          onPressed: _captureDelivery,
                          icon: const Icon(Icons.bolt),
                          label: const Text('Trigger Auto-Clip'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
