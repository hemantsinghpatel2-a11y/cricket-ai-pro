import 'dart:math' as math;

import 'package:flutter/foundation.dart';

import '../../models/enums.dart';
import 'ball_stump_detector.dart';

/// Pure-Dart automatic Computer-Vision HSV/Color + Frame-Differencing Motion
/// ball tracker used whenever `assets/models/cricket_ball_stumps.tflite` is not
/// bundled yet. Works on raw NV21 (Y + interleaved VU) camera frames out of the box.
class CvMotionHsvBallTracker {
  Uint8List? _prevYPlane;
  int _prevWidth = 0;
  int _prevHeight = 0;

  /// Reset temporal background buffer when starting a new session.
  void reset() {
    _prevYPlane = null;
    _prevWidth = 0;
    _prevHeight = 0;
  }

  /// Processes an NV21 frame and returns:
  /// - `boxes`: best moving color-matched ball candidate + estimated stump anchor
  /// - `motionEnergy`: normalized frame-diff energy (0.0 – 1.0) for auto-clipping
  /// - `lumaMean`: average brightness (0 – 255) for lighting check
  ({
    List<DetectionBox> boxes,
    double motionEnergy,
    double lumaMean,
  }) analyzeNv21Frame({
    required Uint8List nv21Bytes,
    required int width,
    required int height,
    required BallType ballType,
  }) {
    final ySize = width * height;
    if (width <= 0 || height <= 0 || nv21Bytes.length < ySize) {
      return (boxes: const <DetectionBox>[], motionEnergy: 0.0, lumaMean: 0.0);
    }

    final preset = BallDetectionPreset.forBallType(ballType);
    final hasUv = nv21Bytes.length >= ySize + (ySize ~/ 2);
    final prev = (_prevYPlane != null && _prevWidth == width && _prevHeight == height)
        ? _prevYPlane
        : null;

    // Stride sampling keeps analysis <3 ms on mid-range Android CPUs.
    final step = width >= 320 ? 4 : 2;
    var samples = 0;
    var lumaSum = 0;
    var motionCount = 0;

    var bestScore = 0.0;
    var sumX = 0.0;
    var sumY = 0.0;
    var weightSum = 0.0;
    var matchedCount = 0;

    for (var y = 0; y < height; y += step) {
      final rowOff = y * width;
      final uvRowOff = ySize + (y >> 1) * width;
      for (var x = 0; x < width; x += step) {
        final idx = rowOff + x;
        final lum = nv21Bytes[idx];
        lumaSum += lum;
        samples++;

        var diff = 0;
        if (prev != null) {
          diff = (lum - prev[idx]).abs();
          if (diff > 22) motionCount++;
        }

        // Convert YUV (NV21 = V,U interleaved) to approximate HSV.
        var colorScore = 0.0;
        if (hasUv) {
          final uvIdx = uvRowOff + (x & ~1);
          if (uvIdx + 1 < nv21Bytes.length) {
            final v = nv21Bytes[uvIdx] - 128;
            final u = nv21Bytes[uvIdx + 1] - 128;
            final r = (lum + 1.402 * v).clamp(0.0, 255.0);
            final g = (lum - 0.344136 * u - 0.714136 * v).clamp(0.0, 255.0);
            final b = (lum + 1.772 * u).clamp(0.0, 255.0);
            final hsv = _rgbToHsv(r, g, b);
            colorScore = _scoreColorPreset(hsv.$1, hsv.$2, hsv.$3, preset);
          }
        } else {
          // Luma-only fallback (e.g. white leather ball / bright contrast blob)
          colorScore = lum > 195 ? 0.65 : 0.0;
        }

        // Fuse motion diff + color match so stationary background objects are ignored.
        final motionBoost = prev == null ? 0.25 : (diff / 90.0).clamp(0.0, 1.0);
        final pixelScore = colorScore * (0.35 + 0.65 * motionBoost);
        if (pixelScore > 0.42 && (prev == null || diff > 16)) {
          sumX += x * pixelScore;
          sumY += y * pixelScore;
          weightSum += pixelScore;
          matchedCount++;
          if (pixelScore > bestScore) bestScore = pixelScore;
        }
      }
    }

    // Store current Y plane for next frame differencing.
    _prevYPlane = Uint8List.fromList(nv21Bytes.sublist(0, ySize));
    _prevWidth = width;
    _prevHeight = height;

    final lumaMean = samples == 0 ? 0.0 : lumaSum / samples;
    final motionEnergy = samples == 0 ? 0.0 : (motionCount / samples).clamp(0.0, 1.0);

    final boxes = <DetectionBox>[];
    if (weightSum > 0 && matchedCount >= 1) {
      final cx = (sumX / weightSum) / width;
      final cy = (sumY / weightSum) / height;
      final conf = (bestScore * 0.65 + motionEnergy * 1.4).clamp(0.35, 0.92);
      boxes.add(
        DetectionBox(
          classId: ballType.isTennis ? 1 : 0,
          label: ballType.isTennis
              ? BallStumpDetector.labels[1]
              : BallStumpDetector.labels[0],
          confidence: conf,
          cx: cx.clamp(0.0, 1.0),
          cy: cy.clamp(0.0, 1.0),
          width: 0.036,
          height: 0.036,
        ),
      );
    }

    return (boxes: boxes, motionEnergy: motionEnergy, lumaMean: lumaMean);
  }

  double _scoreColorPreset(double h, double s, double v, BallDetectionPreset p) {
    if (p.ballType == BallType.leatherWhite) {
      // High brightness, low saturation.
      return (v > 0.72 && s < 0.25) ? 0.85 : 0.0;
    }
    if (s < p.minSat || v < 0.22) return 0.0;
    final inRange = p.hsvHueMin <= p.hsvHueMax
        ? (h >= p.hsvHueMin && h <= p.hsvHueMax) ||
            (p.hsvHueMin == 0 && h >= 344.0) // wrap red hue around 360°
        : (h >= p.hsvHueMin || h <= p.hsvHueMax);
    if (!inRange) return 0.0;
    return (0.55 + 0.45 * s).clamp(0.0, 1.0);
  }

  /// Converts RGB (0–255) to (Hue 0–360, Sat 0–1, Val 0–1).
  (double, double, double) _rgbToHsv(double r, double g, double b) {
    final rn = r / 255.0;
    final gn = g / 255.0;
    final bn = b / 255.0;
    final cMax = math.max(rn, math.max(gn, bn));
    final cMin = math.min(rn, math.min(gn, bn));
    final delta = cMax - cMin;

    double h = 0.0;
    if (delta > 1e-6) {
      if (cMax == rn) {
        h = 60.0 * (((gn - bn) / delta) % 6.0);
      } else if (cMax == gn) {
        h = 60.0 * (((bn - rn) / delta) + 2.0);
      } else {
        h = 60.0 * (((rn - gn) / delta) + 4.0);
      }
      if (h < 0) h += 360.0;
    }
    final s = cMax <= 1e-6 ? 0.0 : delta / cMax;
    return (h, s, cMax);
  }
}
