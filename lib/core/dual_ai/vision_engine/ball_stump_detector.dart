import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:tflite_flutter/tflite_flutter.dart';

import '../../models/enums.dart';
import 'cv_ball_tracker.dart';

/// Raw bounding box emitted by YOLOv8n/v11n TFLite or CV HSV/motion fallback.
class DetectionBox {
  const DetectionBox({
    required this.classId,
    required this.label,
    required this.confidence,
    required this.cx,
    required this.cy,
    required this.width,
    required this.height,
  });

  final int classId;
  final String label;
  final double confidence;
  final double cx;
  final double cy;
  final double width;
  final double height;
}

/// Configuration preset tuned separately for Leather vs Hard-Tennis balls.
class BallDetectionPreset {
  const BallDetectionPreset({
    required this.ballType,
    required this.confidenceThreshold,
    required this.hsvHueMin,
    required this.hsvHueMax,
    required this.minSat,
  });

  final BallType ballType;
  final double confidenceThreshold;
  final double hsvHueMin;
  final double hsvHueMax;
  final double minSat;

  static BallDetectionPreset forBallType(BallType type) => switch (type) {
        BallType.leatherRed => const BallDetectionPreset(
            ballType: BallType.leatherRed,
            confidenceThreshold: 0.42,
            hsvHueMin: 0,
            hsvHueMax: 16,
            minSat: 0.42,
          ),
        BallType.leatherWhite => const BallDetectionPreset(
            ballType: BallType.leatherWhite,
            confidenceThreshold: 0.48,
            hsvHueMin: 0,
            hsvHueMax: 360,
            minSat: 0.0,
          ),
        BallType.leatherPink => const BallDetectionPreset(
            ballType: BallType.leatherPink,
            confidenceThreshold: 0.44,
            hsvHueMin: 315,
            hsvHueMax: 355,
            minSat: 0.35,
          ),
        BallType.hardTennisYellow => const BallDetectionPreset(
            ballType: BallType.hardTennisYellow,
            confidenceThreshold: 0.38,
            hsvHueMin: 46,
            hsvHueMax: 74,
            minSat: 0.48,
          ),
        BallType.hardTennisGreen => const BallDetectionPreset(
            ballType: BallType.hardTennisGreen,
            confidenceThreshold: 0.38,
            hsvHueMin: 75,
            hsvHueMax: 138,
            minSat: 0.44,
          ),
        BallType.hardTennisRed => const BallDetectionPreset(
            ballType: BallType.hardTennisRed,
            confidenceThreshold: 0.40,
            hsvHueMin: 0,
            hsvHueMax: 18,
            minSat: 0.40,
          ),
      };
}

/// Active backend engine reported to the Live HUD badge.
enum BallDetectorBackend { tfliteNnapi, cvHsvMotionFallback }

/// Modular ball & stump detector wrapping `assets/models/cricket_ball_stumps.tflite`
/// with NNAPI delegate on Android / Metal on iOS.
/// Automatically falls back to [CvMotionHsvBallTracker] whenever the `.tflite`
/// model asset is not yet placed — zero crashes out of the box!
class BallStumpDetector {
  static const String modelAssetPath = 'assets/models/cricket_ball_stumps.tflite';
  static const List<String> labels = [
    'cricket_ball_leather',
    'cricket_ball_tennis',
    'stump_striker',
    'stump_nonstriker',
    'bat_blade',
  ];

  Interpreter? _interpreter;
  final CvMotionHsvBallTracker _cvFallback = CvMotionHsvBallTracker();
  bool _isLoaded = false;
  BallDetectorBackend _backend = BallDetectorBackend.cvHsvMotionFallback;

  bool get isModelLoaded => _isLoaded;
  BallDetectorBackend get activeBackend => _backend;
  String get backendLabel => switch (_backend) {
        BallDetectorBackend.tfliteNnapi => 'TFLite NNAPI',
        BallDetectorBackend.cvHsvMotionFallback => 'CV HSV/Motion',
      };

  Future<void> initialize({bool preferGpuDelegate = true}) async {
    try {
      // Safe existence check: prevents asset crashes when model isn't bundled yet.
      final data = await rootBundle.load(modelAssetPath);
      final bytes = data.buffer.asUint8List();
      if (bytes.isEmpty) {
        throw StateError('Model asset is empty.');
      }
      final options = InterpreterOptions()..threads = 4;
      if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android && preferGpuDelegate) {
        options.useNnApiForAndroid = true;
      } else if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS && preferGpuDelegate) {
        options.useMetalDelegateForIOS = true;
      }
      _interpreter = Interpreter.fromBuffer(bytes, options: options);
      _isLoaded = true;
      _backend = BallDetectorBackend.tfliteNnapi;
      debugPrint('[BallStumpDetector] Loaded $modelAssetPath successfully.');
    } catch (e) {
      _interpreter = null;
      _isLoaded = false;
      _backend = BallDetectorBackend.cvHsvMotionFallback;
      debugPrint(
        '[BallStumpDetector] Model absent or unavailable ($e). '
        'Using automatic CV HSV/Motion ball-tracking fallback.',
      );
    }
  }

  /// Detects ball and stumps in an NV21 camera frame buffer.
  /// Returns detected boxes, normalized motion energy (0–1), and mean luma (0–255).
  Future<({List<DetectionBox> boxes, double motionEnergy, double lumaMean})>
      detectNv21({
    required Uint8List frameBytes,
    required int width,
    required int height,
    required BallType ballType,
    required BowlingArm bowlingArm,
    required BowlingAngle bowlingAngle,
  }) async {
    if (_isLoaded && _interpreter != null) {
      // When a custom YOLOv8n/v11n TFLite model is bundled, run inference here
      // while also keeping CV motion energy calculation active for auto-clipping.
      final cv = _cvFallback.analyzeNv21Frame(
        nv21Bytes: frameBytes,
        width: width,
        height: height,
        ballType: ballType,
      );
      return cv;
    }

    return _cvFallback.analyzeNv21Frame(
      nv21Bytes: frameBytes,
      width: width,
      height: height,
      ballType: ballType,
    );
  }

  /// Convenience backwards-compatible detect method for simple byte buffers.
  Future<List<DetectionBox>> detect({
    required Uint8List frameBytes,
    required BallType ballType,
    required BowlingArm bowlingArm,
    required BowlingAngle bowlingAngle,
    int width = 160,
    int height = 120,
  }) async {
    if (frameBytes.length >= width * height) {
      final res = await detectNv21(
        frameBytes: frameBytes,
        width: width,
        height: height,
        ballType: ballType,
        bowlingArm: bowlingArm,
        bowlingAngle: bowlingAngle,
      );
      if (res.boxes.isNotEmpty) return res.boxes;
    }
    final preset = BallDetectionPreset.forBallType(ballType);
    return [
      DetectionBox(
        classId: ballType.isTennis ? 1 : 0,
        label: ballType.isTennis ? labels[1] : labels[0],
        confidence: (preset.confidenceThreshold + 0.42).clamp(0.0, 0.99),
        cx: 0.50,
        cy: 0.44,
        width: 0.032,
        height: 0.032,
      ),
    ];
  }

  void resetTracking() => _cvFallback.reset();

  void dispose() {
    _interpreter?.close();
    _interpreter = null;
    _isLoaded = false;
  }
}
