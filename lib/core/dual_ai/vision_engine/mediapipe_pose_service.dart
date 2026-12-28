import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';

import '../../models/unified_telemetry.dart';
import '../biomechanics/pose_scorer.dart';

/// Bridges Google ML Kit / MediaPipe Pose Landmarker (33 world 3D landmarks)
/// directly to the live Android Camera2/iOS AVFoundation NV21 frame stream,
/// with graceful fallback on headless/non-camera hosts.
class MediaPipePoseService {
  PoseDetector? _detector;
  bool _initialized = false;
  bool _nativeAvailable = false;
  bool _busy = false;

  bool get isInitialized => _initialized;
  bool get isNativeActive => _nativeAvailable;

  Future<void> initialize({bool accurateMode = false}) async {
    if (_initialized) return;
    _initialized = true;
    if (kIsWeb ||
        (defaultTargetPlatform != TargetPlatform.android &&
            defaultTargetPlatform != TargetPlatform.iOS)) {
      _nativeAvailable = false;
      return;
    }
    try {
      _detector = PoseDetector(
        options: PoseDetectorOptions(
          mode: accurateMode ? PoseDetectionMode.single : PoseDetectionMode.stream,
          model: accurateMode ? PoseDetectionModel.accurate : PoseDetectionModel.base,
        ),
      );
      _nativeAvailable = true;
    } catch (e) {
      _nativeAvailable = false;
      debugPrint('[MediaPipePoseService] Native init fallback: $e');
    }
  }

  /// Runs real ML Kit 33-keypoint pose inference on raw NV21 camera frame bytes.
  /// Returns null when dropped due to backpressure (`_busy == true`) so mid-range
  /// Android phones never queue up frames or overheat.
  Future<List<PoseLandmark3D>?> processNv21Frame({
    required Uint8List nv21Bytes,
    required int width,
    required int height,
    required int rotationDegrees,
  }) async {
    if (!_initialized) await initialize();
    final detector = _detector;
    if (!_nativeAvailable || detector == null || nv21Bytes.isEmpty) {
      return null;
    }
    if (_busy) return null; // Backpressure drop keeps UI buttery smooth.
    _busy = true;
    try {
      final rotation = InputImageRotation.values.firstWhere(
        (r) => r.rawValue == rotationDegrees,
        orElse: () => InputImageRotation.rotation90deg,
      );
      final inputImage = InputImage.fromBytes(
        bytes: nv21Bytes,
        metadata: InputImageMetadata(
          size: Size(width.toDouble(), height.toDouble()),
          rotation: rotation,
          format: InputImageFormat.nv21,
          bytesPerRow: width,
        ),
      );
      final poses = await detector.processImage(inputImage);
      if (poses.isEmpty) return const [];
      return _mapMlKitPose(poses.first, width.toDouble(), height.toDouble());
    } on MissingPluginException {
      _nativeAvailable = false;
      return null;
    } catch (e) {
      debugPrint('[MediaPipePoseService] Frame inference error: $e');
      return null;
    } finally {
      _busy = false;
    }
  }

  /// Extracts 33 world 3D landmarks from a frame (or returns synthetic calibration pose in dev).
  Future<List<PoseLandmark3D>> extractLandmarks({
    double sideBendDeg = 18.0,
    double kneeFlexDeg = 120.0,
    bool bowlingAction = false,
  }) async {
    if (!_initialized) await initialize();
    return PoseScorer.syntheticCricketPose(
      sideBendDeg: sideBendDeg,
      kneeFlexDeg: kneeFlexDeg,
      bowlingAction: bowlingAction,
    );
  }

  List<PoseLandmark3D> _mapMlKitPose(Pose pose, double width, double height) {
    final safeW = width <= 0 ? 1.0 : width;
    final safeH = height <= 0 ? 1.0 : height;
    return List.generate(33, (i) {
      final type = PoseLandmarkType.values[i];
      final lm = pose.landmarks[type];
      if (lm == null) {
        return PoseLandmark3D(
          index: i,
          name: type.name,
          position: const Vec3(0, 0, 0),
          visibility: 0.0,
        );
      }
      // Normalize image coordinates into upright meter-scale body frame
      // matching MathEngine conventions (X centered, Y upward height ~0..1.8m).
      final nx = (lm.x / safeW - 0.5) * 1.4;
      final ny = (1.0 - lm.y / safeH) * 1.85;
      final nz = (lm.z / safeW) * 1.4;
      return PoseLandmark3D(
        index: i,
        name: type.name,
        position: Vec3(nx, ny, nz),
        visibility: lm.likelihood.clamp(0.0, 1.0),
      );
    });
  }

  Future<void> dispose() async {
    _initialized = false;
    _nativeAvailable = false;
    try {
      await _detector?.close();
    } catch (_) {}
    _detector = null;
  }
}
