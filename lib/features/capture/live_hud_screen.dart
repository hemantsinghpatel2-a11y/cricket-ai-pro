import 'dart:async';

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../core/dual_ai/vision_engine/ball_stump_detector.dart';
import '../../core/dual_ai/vision_engine/camera_image_converter.dart';
import '../../core/dual_ai/vision_engine/cv_ball_tracker.dart';
import '../../core/dual_ai/vision_engine/ekf_ball_tracker.dart';
import '../../core/dual_ai/vision_engine/live_frame_pipeline.dart';
import '../../core/dual_ai/vision_engine/live_pose_painter.dart';
import '../../core/dual_ai/vision_engine/mediapipe_pose_service.dart';
import '../../core/models/unified_telemetry.dart';
import '../../core/providers/app_providers.dart';
import '../../core/services/video_storage_service.dart';
import '../../core/theme/app_theme.dart';

enum CameraHudMode { liveAiAnalysis, recordVideo }

/// Screen 4: REAL 2-Mode Production Camera HUD
/// - Mode 1 (`liveAiAnalysis`): Runs `startImageStream()` -> stride-aware YUV_420_888->NV21
///   conversion -> real 33-keypoint ML Kit Pose overlay + live angles + real HSV/YUV ball blob tracking.
/// - Mode 2 (`recordVideo`): Cleanly stops image stream before calling `startVideoRecording()`
///   (avoids mid-range Android `CAMERA_ERROR (3)` stream conflicts!), saves real `.mp4`,
///   and opens straight into Replay & Telestrator.
class LiveHudScreen extends ConsumerStatefulWidget {
  const LiveHudScreen({super.key});

  @override
  ConsumerState<LiveHudScreen> createState() => _LiveHudScreenState();
}

class _LiveHudScreenState extends ConsumerState<LiveHudScreen>
    with WidgetsBindingObserver {
  CameraController? _controller;
  List<CameraDescription> _cameras = const [];
  int _cameraIdx = 0;

  CameraHudMode _mode = CameraHudMode.liveAiAnalysis;
  bool _permissionDenied = false;
  bool _permanentlyDenied = false;
  bool _initializing = false;
  bool _isStreaming = false;
  bool _isRecording = false;
  bool _exposureLocked = false;
  String? _errorText;
  String? _statusToast;

  // Real live telemetry (never fabricated)
  final CvMotionHsvBallTracker _cvTracker = CvMotionHsvBallTracker();
  EkfBallTracker? _ekf;
  LivePoseResult? _livePose;
  DetectionBox? _detectedBall;
  double _motionEnergy = 0.0;
  double _measuredFps = 0.0;
  int _frameCountWindow = 0;
  DateTime _fpsWindowStart = DateTime.now();
  DateTime? _recordingStartedAt;
  Timer? _recordClock;
  int _recordSeconds = 0;
  int _savedClipsCount = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _requestPermissionsAndStart();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final ctrl = _controller;
    if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused) {
      _safeDisposeCamera(ctrl);
    } else if (state == AppLifecycleState.resumed && !_permissionDenied) {
      _initCamera();
    }
  }

  Future<void> _safeDisposeCamera(CameraController? ctrl) async {
    _recordClock?.cancel();
    _controller = null;
    _isStreaming = false;
    _isRecording = false;
    if (ctrl != null) {
      try {
        if (ctrl.value.isStreamingImages) await ctrl.stopImageStream();
      } catch (_) {}
      try {
        if (ctrl.value.isRecordingVideo) await ctrl.stopVideoRecording();
      } catch (_) {}
      await ctrl.dispose();
    }
    if (mounted) setState(() {});
  }

  Future<void> _requestPermissionsAndStart() async {
    if (kIsWeb ||
        (defaultTargetPlatform != TargetPlatform.android &&
            defaultTargetPlatform != TargetPlatform.iOS)) {
      if (mounted) {
        setState(() {
          _errorText = 'Live camera & ML Kit pose require a physical Android or iOS device.';
        });
      }
      return;
    }

    final statuses = await [
      Permission.camera,
      Permission.microphone,
    ].request();

    if (!mounted) return;
    final cam = statuses[Permission.camera];
    if (cam == null || !cam.isGranted) {
      setState(() {
        _permissionDenied = true;
        _permanentlyDenied = cam?.isPermanentlyDenied ?? false;
      });
      return;
    }

    setState(() {
      _permissionDenied = false;
      _permanentlyDenied = false;
      _errorText = null;
    });
    await ref.read(poseServiceProvider).initialize();
    await _initCamera();
  }

  Future<void> _initCamera() async {
    if (_initializing) return;
    _initializing = true;
    try {
      if (_cameras.isEmpty) {
        _cameras = await availableCameras();
      }
      if (_cameras.isEmpty) {
        if (mounted) setState(() => _errorText = 'No camera sensor available on this device.');
        return;
      }

      await _safeDisposeCamera(_controller);

      final camera = _cameras[_cameraIdx % _cameras.length];
      final ctrl = CameraController(
        camera,
        ResolutionPreset.medium,
        enableAudio: true,
        imageFormatGroup: defaultTargetPlatform == TargetPlatform.android
            ? ImageFormatGroup.nv21
            : ImageFormatGroup.bgra8888,
      );
      await ctrl.initialize();
      if (!mounted) {
        await ctrl.dispose();
        return;
      }

      final settings = ref.read(appSettingsProvider);
      _ekf = EkfBallTracker(ballType: settings.ballType);
      _cvTracker.reset();

      setState(() {
        _controller = ctrl;
        _errorText = null;
      });

      if (_mode == CameraHudMode.liveAiAnalysis) {
        await _startImageStream();
      }
    } catch (e) {
      if (mounted) {
        setState(() => _errorText = 'Camera initialization failed: $e');
      }
    } finally {
      _initializing = false;
    }
  }

  Future<void> _startImageStream() async {
    final ctrl = _controller;
    if (ctrl == null || !ctrl.value.isInitialized || _isStreaming || _isRecording) {
      return;
    }
    try {
      _fpsWindowStart = DateTime.now();
      _frameCountWindow = 0;
      await ctrl.startImageStream(_onCameraImage);
      if (mounted) setState(() => _isStreaming = true);
    } catch (e) {
      if (mounted) {
        setState(() => _statusToast = 'Stream error: $e');
      }
    }
  }

  Future<void> _stopImageStream() async {
    final ctrl = _controller;
    if (ctrl == null || !_isStreaming) return;
    try {
      if (ctrl.value.isStreamingImages) {
        await ctrl.stopImageStream();
      }
    } catch (_) {}
    if (mounted) {
      setState(() {
        _isStreaming = false;
        _measuredFps = 0.0;
      });
    }
  }

  void _onCameraImage(CameraImage image) {
    final ctrl = _controller;
    if (ctrl == null || !mounted || _mode != CameraHudMode.liveAiAnalysis) return;

    // Real measured FPS from incoming CameraImage timestamps.
    _frameCountWindow++;
    final elapsedMs = DateTime.now().difference(_fpsWindowStart).inMilliseconds;
    if (elapsedMs >= 500) {
      final fps = (_frameCountWindow * 1000.0) / elapsedMs;
      _frameCountWindow = 0;
      _fpsWindowStart = DateTime.now();
      if (mounted) setState(() => _measuredFps = fps);
    }

    final poseService = ref.read(poseServiceProvider);
    if (poseService.isBusy) return; // Single-inference-in-flight throttle.

    final converted = CameraImageConverter.toInputImage(
      image,
      ctrl.description,
      ctrl.value.deviceOrientation,
    );
    if (converted == null) return;

    final settings = ref.read(appSettingsProvider);

    // 1. Real HSV/YUV motion ball blob detection on contiguous NV21 frame bytes.
    if (converted.nv21Bytes.isNotEmpty) {
      final cvRes = _cvTracker.analyzeNv21Frame(
        nv21Bytes: converted.nv21Bytes,
        width: converted.width,
        height: converted.height,
        ballType: settings.ballType,
      );
      final bestBall = cvRes.boxes.isNotEmpty ? cvRes.boxes.first : null;
      if (bestBall != null) {
        _ekf?.update(
          Vec3((bestBall.cx - 0.5) * 3.05, (1.0 - bestBall.cy) * 20.12, 0.8),
          0.066,
        );
      }
      if (mounted) {
        setState(() {
          _motionEnergy = cvRes.motionEnergy;
          _detectedBall = bestBall;
        });
      }
    }

    // 2. Real Google ML Kit 33-keypoint Pose Detection.
    unawaited(
      poseService
          .processInputImage(
            inputImage: converted.inputImage,
            imageWidth: converted.width,
            imageHeight: converted.height,
            rotationDegrees: converted.rotationDegrees,
          )
          .then((result) {
        if (!mounted || result == null) return;
        setState(() => _livePose = result);
      }),
    );
  }

  Future<void> _switchMode(CameraHudMode next) async {
    if (_mode == next) return;
    if (_isRecording) await _stopVideoRecording();
    if (next == CameraHudMode.recordVideo) {
      await _stopImageStream();
      setState(() {
        _mode = next;
        _livePose = null;
        _detectedBall = null;
        _statusToast = 'Record Video mode ready — tap Record to save real .mp4';
      });
    } else {
      setState(() {
        _mode = next;
        _statusToast = 'Live AI Analysis mode active (33-keypoint ML Kit)';
      });
      await _startImageStream();
    }
  }

  Future<void> _startVideoRecording() async {
    final ctrl = _controller;
    if (ctrl == null || !ctrl.value.isInitialized || _isRecording) return;
    // CRITICAL: Always stop image stream before video recording on Android!
    await _stopImageStream();
    try {
      await ctrl.startVideoRecording();
      _recordingStartedAt = DateTime.now();
      _recordSeconds = 0;
      _recordClock?.cancel();
      _recordClock = Timer.periodic(const Duration(seconds: 1), (_) {
        if (!mounted || !_isRecording) return;
        setState(() => _recordSeconds++);
      });
      if (mounted) {
        setState(() {
          _isRecording = true;
          _statusToast = 'Recording real .mp4 video...';
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _statusToast = 'Recording failed: $e');
      }
    }
  }

  Future<void> _stopVideoRecording() async {
    final ctrl = _controller;
    if (ctrl == null || !_isRecording) return;
    _recordClock?.cancel();
    try {
      final XFile xfile = await ctrl.stopVideoRecording();
      final savedPath = await VideoStorageService.persistVideoFile(xfile.path, prefix: 'net');
      final durationMs = _recordingStartedAt != null
          ? DateTime.now().difference(_recordingStartedAt!).inMilliseconds
          : await VideoStorageService.readVideoDurationMs(savedPath);
      final s = ref.read(appSettingsProvider);
      final realEntry = RealTelemetryBuilder.fromRealCapture(
        deliveryId: 'clip-${DateTime.now().millisecondsSinceEpoch % 100000}',
        sessionId: 'session-${DateTime.now().toIso8601String().substring(0, 10)}',
        sourceLabel: 'Live Camera Clip',
        ballType: s.ballType,
        feedType: s.feedType,
        clipPath: savedPath,
        clipDurationMs: durationMs,
        measuredPose: _livePose,
        detectedBall: _detectedBall,
      );
      ref.read(deliveriesProvider.notifier).addDelivery(realEntry);
      ref.read(selectedDeliveryIdProvider.notifier).select(realEntry.deliveryId);
      if (mounted) {
        setState(() {
          _isRecording = false;
          _savedClipsCount++;
          _statusToast = 'Saved real .mp4 (${(durationMs / 1000).toStringAsFixed(1)}s) — ready in Replay!';
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isRecording = false;
          _statusToast = 'Failed stopping video: $e';
        });
      }
    }
  }

  Future<void> _markCurrentLiveBall() async {
    final s = ref.read(appSettingsProvider);
    final vy = _ekf?.velocity.y.abs() ?? 0.0;
    final hasSpeed = _detectedBall != null && vy > 4.0 && vy < 48.0;
    final entry = RealTelemetryBuilder.fromRealCapture(
      deliveryId: 'live-${DateTime.now().millisecondsSinceEpoch % 100000}',
      sessionId: 'session-${DateTime.now().toIso8601String().substring(0, 10)}',
      sourceLabel: 'Live AI Snapshot',
      ballType: s.ballType,
      feedType: s.feedType,
      measuredPose: _livePose,
      measuredSpeedKph: hasSpeed ? vy * 3.6 : null,
      detectedBall: _detectedBall,
    );
    ref.read(deliveriesProvider.notifier).addDelivery(entry);
    ref.read(selectedDeliveryIdProvider.notifier).select(entry.deliveryId);
    setState(() {
      _savedClipsCount++;
      _statusToast = _livePose != null
          ? 'Saved real pose snapshot (Knee ${_livePose!.frontKneeAngleDeg.toStringAsFixed(0)}°, Spine ${_livePose!.lateralTrunkFlexionDeg.abs().toStringAsFixed(1)}°)'
          : 'Saved snapshot (no pose detected in frame yet).';
    });
  }

  Future<void> _importFromGallery() async {
    final savedPath = await VideoStorageService.pickVideoFromGallery();
    if (savedPath == null) return;
    final durationMs = await VideoStorageService.readVideoDurationMs(savedPath);
    final s = ref.read(appSettingsProvider);
    final entry = RealTelemetryBuilder.fromRealCapture(
      deliveryId: 'gal-${DateTime.now().millisecondsSinceEpoch % 100000}',
      sessionId: 'gallery-import',
      sourceLabel: 'Gallery Import',
      ballType: s.ballType,
      feedType: s.feedType,
      clipPath: savedPath,
      clipDurationMs: durationMs,
    );
    ref.read(deliveriesProvider.notifier).addDelivery(entry);
    ref.read(selectedDeliveryIdProvider.notifier).select(entry.deliveryId);
    if (!mounted) return;
    context.push('/replay');
  }

  Future<void> _toggleExposureFocusLock() async {
    final ctrl = _controller;
    if (ctrl == null || !ctrl.value.isInitialized) return;
    final next = !_exposureLocked;
    try {
      await ctrl.setExposureMode(next ? ExposureMode.locked : ExposureMode.auto);
      await ctrl.setFocusMode(next ? FocusMode.locked : FocusMode.auto);
      if (mounted) setState(() => _exposureLocked = next);
    } catch (_) {}
  }

  Future<void> _switchCamera() async {
    if (_cameras.length < 2) return;
    if (_isRecording) await _stopVideoRecording();
    _cameraIdx = (_cameraIdx + 1) % _cameras.length;
    await _initCamera();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _safeDisposeCamera(_controller);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = _controller;
    final isFront = ctrl?.description.lensDirection == CameraLensDirection.front;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => context.pop(),
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  StatusPill(
                    label: _isRecording
                        ? 'REC ${_recordSeconds}s'
                        : '${_measuredFps.toStringAsFixed(1)} FPS',
                    color: _isRecording
                        ? AppColors.danger
                        : (_measuredFps > 0 ? AppColors.primary : AppColors.textMuted),
                    icon: _isRecording ? Icons.fiber_manual_record : Icons.speed,
                  ),
                  const SizedBox(width: 6),
                  StatusPill(
                    label: _mode == CameraHudMode.liveAiAnalysis ? 'LIVE AI' : 'VIDEO',
                    color: AppColors.secondary,
                  ),
                  const Spacer(),
                  IconButton(
                    tooltip: 'Lock Focus/Exposure',
                    onPressed: _toggleExposureFocusLock,
                    icon: Icon(
                      _exposureLocked ? Icons.lock : Icons.lock_open,
                      color: _exposureLocked ? AppColors.accent : Colors.white70,
                      size: 20,
                    ),
                  ),
                  if (_cameras.length > 1)
                    IconButton(
                      tooltip: 'Switch Back/Front Camera',
                      onPressed: _switchCamera,
                      icon: const Icon(Icons.cameraswitch, color: Colors.white70, size: 22),
                    ),
                  IconButton(
                    tooltip: 'Import Video from Gallery',
                    onPressed: _importFromGallery,
                    icon: const Icon(Icons.video_library_outlined, color: AppColors.secondary, size: 21),
                  ),
                ],
              ),
            ),

            // Real motion energy bar
            if (_mode == CameraHudMode.liveAiAnalysis)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: LinearProgressIndicator(
                  value: _motionEnergy.clamp(0.0, 1.0),
                  minHeight: 3,
                  backgroundColor: AppColors.surfaceElevated,
                  valueColor: AlwaysStoppedAnimation(
                    _motionEnergy >= 0.20 ? AppColors.danger : AppColors.primary,
                  ),
                ),
              ),

            // Main Camera Stack
            Expanded(
              child: Container(
                margin: const EdgeInsets.fromLTRB(10, 6, 10, 6),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: _isRecording ? AppColors.danger : AppColors.border,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: _buildViewport(ctrl, isFront),
                ),
              ),
            ),

            // Bottom Control Deck
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
              child: Column(
                children: [
                  SegmentedButton<CameraHudMode>(
                    segments: const [
                      ButtonSegment(
                        value: CameraHudMode.liveAiAnalysis,
                        label: Text('Live AI Pose'),
                        icon: Icon(Icons.accessibility_new, size: 17),
                      ),
                      ButtonSegment(
                        value: CameraHudMode.recordVideo,
                        label: Text('Record Video'),
                        icon: Icon(Icons.videocam, size: 17),
                      ),
                    ],
                    selected: {_mode},
                    onSelectionChanged: (s) => _switchMode(s.first),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _savedClipsCount > 0 || ref.watch(deliveriesProvider).isNotEmpty
                              ? () => context.push('/replay')
                              : _importFromGallery,
                          icon: Icon(
                            ref.watch(deliveriesProvider).isNotEmpty
                                ? Icons.play_circle_outline
                                : Icons.video_library_outlined,
                            size: 18,
                          ),
                          label: Text(
                            ref.watch(deliveriesProvider).isNotEmpty
                                ? 'Replay ($_savedClipsCount)'
                                : 'Gallery',
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        flex: 2,
                        child: _mode == CameraHudMode.recordVideo
                            ? ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      _isRecording ? AppColors.danger : AppColors.primary,
                                  foregroundColor: _isRecording ? Colors.white : const Color(0xFF062111),
                                ),
                                onPressed: _permissionDenied
                                    ? _requestPermissionsAndStart
                                    : (_isRecording ? _stopVideoRecording : _startVideoRecording),
                                icon: Icon(_isRecording ? Icons.stop : Icons.fiber_manual_record),
                                label: Text(_isRecording ? 'Stop & Save .mp4' : 'Start Recording'),
                              )
                            : ElevatedButton.icon(
                                onPressed: _permissionDenied
                                    ? _requestPermissionsAndStart
                                    : _markCurrentLiveBall,
                                icon: const Icon(Icons.bookmark_add_outlined),
                                label: const Text('Mark Ball / Save Pose'),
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

  Widget _buildViewport(CameraController? ctrl, bool isFront) {
    if (_permissionDenied) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.no_photography_outlined, color: AppColors.danger, size: 46),
              const SizedBox(height: 12),
              const Text(
                'Camera & Microphone permission needed to open the real camera.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.white),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: _permanentlyDenied ? openAppSettings : _requestPermissionsAndStart,
                icon: Icon(_permanentlyDenied ? Icons.settings : Icons.camera_alt),
                label: Text(_permanentlyDenied ? 'Open App Settings' : 'Grant Camera Permission'),
              ),
            ],
          ),
        ),
      );
    }

    if (_errorText != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, color: AppColors.accent, size: 40),
              const SizedBox(height: 10),
              Text(
                _errorText!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _importFromGallery,
                icon: const Icon(Icons.video_library_outlined),
                label: const Text('Analyze Video from Gallery'),
              ),
            ],
          ),
        ),
      );
    }

    if (ctrl == null || !ctrl.value.isInitialized) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(color: AppColors.primary),
            SizedBox(height: 12),
            Text('Opening device camera...', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
          ],
        ),
      );
    }

    final pose = _livePose;
    return Stack(
      fit: StackFit.expand,
      children: [
        FittedBox(
          fit: BoxFit.cover,
          child: SizedBox(
            width: ctrl.value.previewSize?.height ?? 480,
            height: ctrl.value.previewSize?.width ?? 640,
            child: CameraPreview(ctrl),
          ),
        ),
        if (_mode == CameraHudMode.liveAiAnalysis)
          CustomPaint(
            painter: LivePoseOverlayPainter(
              pose: pose,
              mirrorX: isFront,
              detectedBall: _detectedBall,
            ),
          ),

        // Live measured biomechanics badges (ONLY shown when real ML Kit pose is detected)
        if (_mode == CameraHudMode.liveAiAnalysis && pose != null)
          Positioned(
            top: 12,
            left: 12,
            right: 12,
            child: Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                StatusPill(
                  label: 'Knee ${pose.frontKneeAngleDeg.toStringAsFixed(0)}°',
                  color: AppColors.secondary,
                ),
                StatusPill(
                  label: 'Head ${pose.headTiltDeg.abs().toStringAsFixed(1)}°',
                  color: pose.headTiltDeg.abs() > 10 ? AppColors.accent : AppColors.primary,
                ),
                StatusPill(
                  label: 'Spine ${pose.lateralTrunkFlexionDeg.abs().toStringAsFixed(1)}°',
                  color: pose.isLumbarWarning ? AppColors.danger : AppColors.primary,
                ),
              ],
            ),
          ),

        if (_statusToast != null)
          Positioned(
            bottom: 12,
            left: 12,
            right: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.72),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.border),
              ),
              child: Text(
                _statusToast!,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 11.5, color: Colors.white),
              ),
            ),
          ),
      ],
    );
  }
}
