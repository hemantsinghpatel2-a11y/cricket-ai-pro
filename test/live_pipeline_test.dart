import 'dart:typed_data';

import 'package:cricket_ai_pro/core/dual_ai/vision_engine/ball_stump_detector.dart';
import 'package:cricket_ai_pro/core/dual_ai/vision_engine/cv_ball_tracker.dart';
import 'package:cricket_ai_pro/core/dual_ai/vision_engine/high_fps_camera_channel.dart';
import 'package:cricket_ai_pro/core/models/enums.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('CvMotionHsvBallTracker detects moving bright white & tennis ball blobs on NV21', () {
    final tracker = CvMotionHsvBallTracker();
    const w = 80;
    const h = 60;
    final ySize = w * h;
    final uvSize = ySize ~/ 2;

    // Frame 1: dark green neutral background
    final frame1 = Uint8List(ySize + uvSize);
    for (var i = 0; i < ySize; i++) {
      frame1[i] = 40;
    }
    for (var i = ySize; i < frame1.length; i++) {
      frame1[i] = 128;
    }
    final r1 = tracker.analyzeNv21Frame(
      nv21Bytes: frame1,
      width: w,
      height: h,
      ballType: BallType.leatherWhite,
    );
    expect(r1.lumaMean, closeTo(40.0, 1.0));

    // Frame 2: bright white ball moving near (60, 28)
    final frame2 = Uint8List.fromList(frame1);
    for (var y = 24; y <= 32; y++) {
      for (var x = 56; x <= 64; x++) {
        frame2[y * w + x] = 245;
      }
    }
    final r2 = tracker.analyzeNv21Frame(
      nv21Bytes: frame2,
      width: w,
      height: h,
      ballType: BallType.leatherWhite,
    );
    expect(r2.motionEnergy, greaterThan(0.0));
    expect(r2.boxes, isNotEmpty);
    expect(r2.boxes.first.cx, closeTo(60 / w, 0.12));
    expect(r2.boxes.first.cy, closeTo(28 / h, 0.12));
  });

  test('BallStumpDetector falls back safely to CV HSV/Motion without .tflite asset', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final detector = BallStumpDetector();
    await detector.initialize();
    expect(detector.isModelLoaded, isFalse);
    expect(detector.activeBackend, BallDetectorBackend.cvHsvMotionFallback);
    expect(detector.backendLabel, 'CV HSV/Motion');
    detector.dispose();
  });

  test('HighFpsCameraChannel Adaptive FPS steps down 120 -> 60 -> 30 cleanly', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final ch = HighFpsCameraChannel();
    expect(ch.currentTargetFps, 120);

    // Thermal trigger steps 120 -> 60
    final step1 = await ch.evaluateAdaptiveFps(actualFps: 75.0, deviceTempC: 44.0);
    expect(step1, 60);
    expect(ch.currentTargetFps, 60);
    expect(ch.isThermalThrottled, isTrue);

    // Thermal trigger steps 60 -> 30
    final step2 = await ch.evaluateAdaptiveFps(actualFps: 38.0, deviceTempC: 44.0);
    expect(step2, 30);
    expect(ch.currentTargetFps, 30);

    // Floor at 30 FPS
    final step3 = await ch.evaluateAdaptiveFps(actualFps: 25.0, deviceTempC: 45.0);
    expect(step3, isNull);
    expect(ch.currentTargetFps, 30);
  });
}
