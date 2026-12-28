import 'dart:math' as math;

import '../../models/enums.dart';
import '../../models/unified_telemetry.dart';
import '../biomechanics/math_engine.dart';

/// Extended Kalman Filter (EKF) state tracker for 3D cricket ball flight.
/// State vector: [x, y, z, vx, vy, vz] with aerodynamic drag + gravity prediction.
class EkfBallTracker {
  EkfBallTracker({required this.ballType})
      : _airDragFactor = _computeDragFactor(ballType);

  final BallType ballType;
  final double _airDragFactor;

  List<double> _state = List<double>.filled(6, 0.0);
  double _pPos = 0.25;
  double _pVel = 1.5;
  bool _initialized = false;
  final List<Vec3> _history = [];

  List<Vec3> get history => List.unmodifiable(_history);
  Vec3 get position => Vec3(_state[0], _state[1], _state[2]);
  Vec3 get velocity => Vec3(_state[3], _state[4], _state[5]);

  void reset() {
    _state = List<double>.filled(6, 0.0);
    _pPos = 0.25;
    _pVel = 1.5;
    _initialized = false;
    _history.clear();
  }

  /// Advances state by dt seconds using gravity + quadratic aerodynamic drag.
  Vec3 predict(double dt) {
    if (!_initialized || dt <= 0) return position;

    final vx = _state[3];
    final vy = _state[4];
    final vz = _state[5];
    final speed = math.sqrt(vx * vx + vy * vy + vz * vz);

    final ax = -_airDragFactor * speed * vx;
    final ay = -_airDragFactor * speed * vy;
    final az = -PitchConstants.gravityMps2 - _airDragFactor * speed * vz;

    _state[0] += vx * dt + 0.5 * ax * dt * dt;
    _state[1] += vy * dt + 0.5 * ay * dt * dt;
    _state[2] = math.max(0.0, _state[2] + vz * dt + 0.5 * az * dt * dt);
    _state[3] += ax * dt;
    _state[4] += ay * dt;
    _state[5] += az * dt;

    _pPos += 0.02 + _pVel * dt * dt;
    _pVel += 0.08;
    return position;
  }

  /// Fuses a noisy 3D ball detection measurement into the EKF state.
  Vec3 update(Vec3 measured, double dt, {double measurementNoise = 0.04}) {
    if (!_initialized) {
      _state = [measured.x, measured.y, measured.z, 0.0, 32.0, -2.0];
      _initialized = true;
      _history.add(measured);
      return position;
    }

    predict(dt);

    // Position Kalman gain
    final kPos = _pPos / (_pPos + measurementNoise);
    final resX = measured.x - _state[0];
    final resY = measured.y - _state[1];
    final resZ = measured.z - _state[2];

    _state[0] += kPos * resX;
    _state[1] += kPos * resY;
    _state[2] = math.max(0.0, _state[2] + kPos * resZ);
    _pPos *= (1.0 - kPos);

    // Velocity correction from residual
    if (dt > 1e-4) {
      final kVel = _pVel / (_pVel + measurementNoise / (dt * dt));
      _state[3] += kVel * (resX / dt);
      _state[4] += kVel * (resY / dt);
      _state[5] += kVel * (resZ / dt);
      _pVel *= (1.0 - kVel * 0.5);
    }

    final est = position;
    _history.add(est);
    return est;
  }

  static double _computeDragFactor(BallType ballType) {
    const airDensity = 1.225; // kg/m^3 at sea level
    final radius = ballType.diameterM / 2.0;
    final area = math.pi * radius * radius;
    return (0.5 * airDensity * ballType.dragCoefficient * area) /
        ballType.massKg;
  }
}
