import 'dart:math' as math;

import '../../models/unified_telemetry.dart';
import '../biomechanics/math_engine.dart';

/// 2D image coordinate in normalized or pixel units.
class Point2D {
  const Point2D(this.x, this.y);
  final double x;
  final double y;
}

/// Computes a 3x3 planar homography matrix H mapping camera image pixels (u, v)
/// to real-world cricket pitch plane coordinates (X, Y in meters: width 3.05 m, length 20.12 m).
/// Supports both auto-detected 6-stump/3-stump anchors and manual 4-point tap fallback.
class HomographySolver {
  HomographySolver({List<double>? matrix})
      : matrix = matrix ?? _identity();

  /// Row-major 3x3 matrix (9 elements).
  final List<double> matrix;

  static List<double> _identity() => [1, 0, 0, 0, 1, 0, 0, 0, 1];

  /// Solves H from 4 source pixel corners (striker left/right, bowler left/right)
  /// to destination pitch rectangle in meters.
  factory HomographySolver.fromFourCorners({
    required List<Point2D> imagePoints,
    bool battingOnlyThreeStumps = false,
  }) {
    if (imagePoints.length != 4) {
      throw ArgumentError('Exactly 4 calibration points are required.');
    }
    final halfW = battingOnlyThreeStumps
        ? PitchConstants.stumpHalfWidthM
        : PitchConstants.pitchWidthM / 2.0;
    final length = battingOnlyThreeStumps ? 3.5 : PitchConstants.pitchLengthM;

    final worldPoints = <Point2D>[
      Point2D(-halfW, 0.0),
      Point2D(halfW, 0.0),
      Point2D(halfW, length),
      Point2D(-halfW, length),
    ];

    final h = _solveDlt(imagePoints, worldPoints);
    return HomographySolver(matrix: h);
  }

  /// Projects a 2D pixel coordinate into pitch plane meters (X, Y).
  Point2D pixelToPitchMeters(Point2D px) {
    final w = matrix[6] * px.x + matrix[7] * px.y + matrix[8];
    if (w.abs() < 1e-9) return const Point2D(0, 0);
    final x = (matrix[0] * px.x + matrix[1] * px.y + matrix[2]) / w;
    final y = (matrix[3] * px.x + matrix[4] * px.y + matrix[5]) / w;
    return Point2D(x, y);
  }

  /// Estimates calibration confidence using pitch aspect ratio consistency.
  double validateCalibration(List<Point2D> imagePoints) {
    if (imagePoints.length != 4) return 0.0;
    final bottomWidth = _dist(imagePoints[0], imagePoints[1]);
    final topWidth = _dist(imagePoints[2], imagePoints[3]);
    final leftSide = _dist(imagePoints[0], imagePoints[3]);
    final rightSide = _dist(imagePoints[1], imagePoints[2]);
    if (bottomWidth < 20 || leftSide < 20) return 0.2;
    final symmetry = 1.0 -
        ((leftSide - rightSide).abs() / math.max(leftSide, rightSide))
            .clamp(0.0, 1.0);
    final perspectiveRatio = (topWidth / bottomWidth).clamp(0.05, 1.0);
    final score = (symmetry * 0.6 + (1.0 - (perspectiveRatio - 0.35).abs()) * 0.4)
        .clamp(0.0, 1.0);
    return double.parse(score.toStringAsFixed(2));
  }

  static double _dist(Point2D a, Point2D b) {
    final dx = a.x - b.x;
    final dy = a.y - b.y;
    return math.sqrt(dx * dx + dy * dy);
  }

  /// Direct Linear Transform (Gaussian elimination on 8x8 system with h33 = 1).
  static List<double> _solveDlt(List<Point2D> src, List<Point2D> dst) {
    final a = List.generate(8, (_) => List<double>.filled(9, 0.0));
    for (var i = 0; i < 4; i++) {
      final sx = src[i].x;
      final sy = src[i].y;
      final dx = dst[i].x;
      final dy = dst[i].y;
      final r1 = i * 2;
      final r2 = r1 + 1;
      a[r1] = [sx, sy, 1, 0, 0, 0, -dx * sx, -dx * sy, dx];
      a[r2] = [0, 0, 0, sx, sy, 1, -dy * sx, -dy * sy, dy];
    }

    // Gaussian elimination with partial pivoting.
    for (var col = 0; col < 8; col++) {
      var pivotRow = col;
      for (var row = col + 1; row < 8; row++) {
        if (a[row][col].abs() > a[pivotRow][col].abs()) pivotRow = row;
      }
      final tmp = a[col];
      a[col] = a[pivotRow];
      a[pivotRow] = tmp;

      final pivot = a[col][col];
      if (pivot.abs() < 1e-12) return _identity();
      for (var j = col; j <= 8; j++) {
        a[col][j] /= pivot;
      }
      for (var row = 0; row < 8; row++) {
        if (row == col) continue;
        final factor = a[row][col];
        for (var j = col; j <= 8; j++) {
          a[row][j] -= factor * a[col][j];
        }
      }
    }
    return [
      a[0][8], a[1][8], a[2][8],
      a[3][8], a[4][8], a[5][8],
      a[6][8], a[7][8], 1.0,
    ];
  }

  /// Helper converting a camera-frame Vec3 into pitch-bounds clamped coordinates.
  Vec3 clampToPitch(Vec3 p) => Vec3(
        p.x.clamp(-PitchConstants.pitchWidthM, PitchConstants.pitchWidthM),
        p.y.clamp(-2.0, PitchConstants.pitchLengthM + 2.0),
        p.z.clamp(0.0, 6.0),
      );
}
