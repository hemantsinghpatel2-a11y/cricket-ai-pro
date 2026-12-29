import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';

import '../../models/unified_telemetry.dart';
import '../biomechanics/math_engine.dart';

/// Live detected pose packet holding both normalized preview coordinates (0..1)
/// for direct overlay drawing over [CameraPreview] and meter-scaled 3D landmarks
/// for biomechanical angle calculations.
class LivePoseResult {
  const LivePoseResult({
    required this.normalizedPoints,
    required this.landmarks3d,
    required this.frontKneeAngleDeg,
    required this.headTiltDeg,
    required this.lateralTrunkFlexionDeg,
    required this.hipShoulderSepDeg,
    required this.confidence,
  });

  /// 33 normalized points (x, y in 0..1 upright image space, z = likelihood).
  final List<Vec3> normalizedPoints;
  final List<PoseLandmark3D> landmarks3d;
  final double frontKneeAngleDeg;
  final double headTiltDeg;
  final double lateralTrunkFlexionDeg;
  final double hipShoulderSepDeg;
  final double confidence;

  bool get isLumbarWarning => lateralTrunkFlexionDeg.abs() > 28.0;
}

/// Real on-device Google ML Kit 33-keypoint Pose Detection service.
/// Uses `PoseDetectionMode.stream` + `PoseDetectionModel.base` with strict
/// single-inference-in-flight throttling (`_isProcessingFrame`).
/// Contains ZERO mock/synthetic pose fallback data.
class MediaPipePoseService {
  PoseDetector? _detector;
  bool _initialized = false;
  bool _isProcessingFrame = false;

  bool get isInitialized => _initialized;
  bool get isBusy => _isProcessingFrame;

  Future<void> initialize() async {
    if (_initialized) return;
    if (kIsWeb ||
        (defaultTargetPlatform != TargetPlatform.android &&
            defaultTargetPlatform != TargetPlatform.iOS)) {
      _initialized = false;
      return;
    }
    try {
      _detector = PoseDetector(
        options: PoseDetectorOptions(
          mode: PoseDetectionMode.stream,
          model: PoseDetectionModel.base,
        ),
      );
      _initialized = true;
    } catch (e) {
      _initialized = false;
      debugPrint('[MediaPipePoseService] Init error: $e');
    }
  }

  /// Processes a real [InputImage] converted via `CameraImageConverter`.
  /// Returns `null` if busy (frame dropped to keep preview smooth) or if no person detected.
  Future<LivePoseResult?> processInputImage({
    required InputImage inputImage,
    required int imageWidth,
    required int imageHeight,
    required int rotationDegrees,
  }) async {
    if (!_initialized) await initialize();
    final detector = _detector;
    if (!_initialized || detector == null || _isProcessingFrame) {
      return null;
    }

    _isProcessingFrame = true;
    try {
      final poses = await detector.processImage(inputImage);
      if (poses.isEmpty) return null;

      // For rotated Android frames (90° or 270°), ML Kit returns coordinates in
      // upright rotated image space where width and height are swapped.
      final swapped = rotationDegrees == 90 || rotationDegrees == 270;
      final uprightW = (swapped ? imageHeight : imageWidth).toDouble();
      final uprightH = (swapped ? imageWidth : imageHeight).toDouble();

      return computeMetricsFromPose(
        poses.first,
        uprightW <= 0 ? 1.0 : uprightW,
        uprightH <= 0 ? 1.0 : uprightH,
      );
    } on MissingPluginException {
      _initialized = false;
      return null;
    } catch (e) {
      debugPrint('[MediaPipePoseService] Inference error: $e');
      return null;
    } finally {
      _isProcessingFrame = false;
    }
  }

  /// Converts a real ML Kit [Pose] into normalized overlay coordinates and real
  /// cricket biomechanics angles.
  static LivePoseResult computeMetricsFromPose(
    Pose pose,
    double uprightW,
    double uprightH,
  ) {
    final normalized = <Vec3>[];
    final landmarks3d = <PoseLandmark3D>[];
    var visSum = 0.0;
    var visCount = 0;

    for (var i = 0; i < 33; i++) {
      final type = PoseLandmarkType.values[i];
      final lm = pose.landmarks[type];
      if (lm == null) {
        normalized.add(const Vec3(0, 0, 0));
        landmarks3d.add(
          PoseLandmark3D(
            index: i,
            name: type.name,
            position: const Vec3(0, 0, 0),
            visibility: 0.0,
          ),
        );
        continue;
      }
      final nx = (lm.x / uprightW).clamp(0.0, 1.0);
      final ny = (lm.y / uprightH).clamp(0.0, 1.0);
      final vis = lm.likelihood.clamp(0.0, 1.0);
      visSum += vis;
      visCount++;

      normalized.add(Vec3(nx, ny, vis));
      // Meter-scale upright coordinates (Y upward, X centered)
      landmarks3d.add(
        PoseLandmark3D(
          index: i,
          name: type.name,
          position: Vec3(
            (nx - 0.5) * 1.6,
            (1.0 - ny) * 1.85,
            (lm.z / uprightW) * 1.6,
          ),
          visibility: vis,
        ),
      );
    }

    // Real front-knee flexion (choose whichever leg is more visible)
    final leftKneeVis =
        (landmarks3d[23].visibility + landmarks3d[25].visibility + landmarks3d[27].visibility) / 3;
    final rightKneeVis =
        (landmarks3d[24].visibility + landmarks3d[26].visibility + landmarks3d[28].visibility) / 3;
    final kneeAngle = leftKneeVis >= rightKneeVis
        ? MathEngine.jointAngleDeg(
            landmarks3d[23].position,
            landmarks3d[25].position,
            landmarks3d[27].position,
          )
        : MathEngine.jointAngleDeg(
            landmarks3d[24].position,
            landmarks3d[26].position,
            landmarks3d[28].position,
          );

    // Real lateral trunk flexion (coronal plane: mid-hip -> mid-shoulder vs vertical)
    final midHip = (landmarks3d[23].position + landmarks3d[24].position) * 0.5;
    final midShoulder = (landmarks3d[11].position + landmarks3d[12].position) * 0.5;
    final trunk = MathEngine.evaluateLateralTrunkFlexion(
      midHip: midHip,
      midShoulder: midShoulder,
      yIsVertical: true,
    );

    // Real head tilt angle from eye-line (leftEye=2, rightEye=5)
    final lEye = landmarks3d[2].position;
    final rEye = landmarks3d[5].position;
    final eyeDy = rEye.y - lEye.y;
    final eyeDx = rEye.x - lEye.x;
    final headTiltDeg = (eyeDx.abs() < 1e-5 && eyeDy.abs() < 1e-5)
        ? 0.0
        : math.atan2(eyeDy, eyeDx.abs()) * (180.0 / math.pi);

    // Real hip-shoulder separation
    final hipSh = MathEngine.evaluateHipShoulderSeparation(
      leftHip: landmarks3d[23].position,
      rightHip: landmarks3d[24].position,
      leftShoulder: landmarks3d[11].position,
      rightShoulder: landmarks3d[12].position,
    );

    return LivePoseResult(
      normalizedPoints: normalized,
      landmarks3d: landmarks3d,
      frontKneeAngleDeg: kneeAngle,
      headTiltDeg: headTiltDeg,
      lateralTrunkFlexionDeg: trunk.angleDeg,
      hipShoulderSepDeg: hipSh.separationDeg,
      confidence: visCount == 0 ? 0.0 : visSum / visCount,
    );
  }

  Future<void> dispose() async {
    _initialized = false;
    _isProcessingFrame = false;
    try {
      await _detector?.close();
    } catch (_) {}
    _detector = null;
  }
}
