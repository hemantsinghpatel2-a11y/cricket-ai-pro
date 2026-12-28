import 'package:flutter/services.dart';

/// Raw NV21 camera frame emitted by the native Android Camera2 / iOS AVFoundation stream.
class CameraFramePacket {
  const CameraFramePacket({
    required this.bytes,
    required this.width,
    required this.height,
    required this.rotationDegrees,
    required this.timestampMs,
    required this.actualFps,
    required this.motionEnergy,
    required this.lumaMean,
  });

  final Uint8List bytes;
  final int width;
  final int height;
  final int rotationDegrees;
  final int timestampMs;
  final double actualFps;
  final double motionEnergy;
  final double lumaMean;

  factory CameraFramePacket.fromMap(Map<dynamic, dynamic> map) => CameraFramePacket(
        bytes: map['bytes'] as Uint8List? ?? Uint8List(0),
        width: (map['width'] as num?)?.toInt() ?? 0,
        height: (map['height'] as num?)?.toInt() ?? 0,
        rotationDegrees: (map['rotation'] as num?)?.toInt() ?? 90,
        timestampMs: (map['timestampMs'] as num?)?.toInt() ??
            DateTime.now().millisecondsSinceEpoch,
        actualFps: (map['actualFps'] as num?)?.toDouble() ?? 30.0,
        motionEnergy: (map['motionEnergy'] as num?)?.toDouble() ?? 0.0,
        lumaMean: (map['lumaMean'] as num?)?.toDouble() ?? 120.0,
      );
}

/// Dart bridge to Native High-FPS Camera Platform Channels:
/// - Android: `HighFpsCameraPlugin.kt` (Camera2 1080p 120->60->30 FPS adaptive + 6s ring buffer + live NV21 stream)
/// - iOS: `HighFpsCameraPlugin.swift` (AVFoundation 1080p 60–120 FPS + 6s ring buffer)
class HighFpsCameraChannel {
  static const MethodChannel _method =
      MethodChannel('com.cricketai.pro/high_fps_camera');
  static const EventChannel _fpsStream =
      EventChannel('com.cricketai.pro/high_fps_telemetry');
  static const EventChannel _frameStream =
      EventChannel('com.cricketai.pro/camera_frames');

  int _currentTargetFps = 120;
  bool _thermalThrottled = false;
  int _consecutiveLowFpsSamples = 0;

  int get currentTargetFps => _currentTargetFps;
  bool get isThermalThrottled => _thermalThrottled;

  /// Stream emitting actual live measured camera FPS from native hardware.
  Stream<double> get actualFpsStream => _fpsStream
      .receiveBroadcastStream()
      .map((event) => (event as num).toDouble());

  /// Stream emitting downscaled NV21 frames for real-time ML Kit Pose & TFLite/CV Ball tracking.
  Stream<CameraFramePacket> get liveFrameStream => _frameStream
      .receiveBroadcastStream()
      .where((event) => event is Map)
      .map((event) => CameraFramePacket.fromMap(event as Map<dynamic, dynamic>));

  Future<bool> startHighFpsCapture({
    int width = 1920,
    int height = 1080,
    int targetFps = 120,
    bool lockExposure = true,
    bool lockFocus = true,
    bool lockZoom = true,
    int ringBufferSeconds = 6,
    bool streamFrames = true,
  }) async {
    _currentTargetFps = targetFps;
    _thermalThrottled = false;
    _consecutiveLowFpsSamples = 0;
    try {
      final res = await _method.invokeMethod<bool>('startCapture', {
        'width': width,
        'height': height,
        'targetFps': targetFps,
        'lockExposure': lockExposure,
        'lockFocus': lockFocus,
        'lockZoom': lockZoom,
        'ringBufferSeconds': ringBufferSeconds,
        'streamFrames': streamFrames,
      });
      return res ?? false;
    } on MissingPluginException {
      return false;
    }
  }

  /// Queries max FPS supported by the device's rear camera sensor.
  Future<int> getMaxSupportedFps() async {
    try {
      return await _method.invokeMethod<int>('getMaxSupportedFps') ?? 60;
    } on MissingPluginException {
      return 60;
    }
  }

  /// Exports last N seconds (3s bowling / 4s batting) from the native RAM ring buffer.
  Future<String?> exportRingBufferClip({
    required int durationMs,
    required bool deleteAfterAnalysis,
  }) async {
    try {
      return await _method.invokeMethod<String>('exportClip', {
        'durationMs': durationMs,
        'ephemeral': deleteAfterAnalysis,
      });
    } on MissingPluginException {
      return null;
    }
  }

  /// Adaptive FPS Fallback ladder: **120 -> 60 -> 30 FPS**
  /// Monitors sustained frame drops or thermal spikes so normal/mid-range Android
  /// phones stay responsive without overheating.
  Future<int?> evaluateAdaptiveFps({
    required double actualFps,
    double deviceTempC = 36.0,
  }) async {
    final isHot = deviceTempC >= 42.5;
    final droppedHard = (_currentTargetFps == 120 && actualFps < 82.0) ||
        (_currentTargetFps == 60 && actualFps < 44.0);

    if (isHot || droppedHard) {
      _consecutiveLowFpsSamples++;
    } else {
      _consecutiveLowFpsSamples = 0;
      return null;
    }

    if (!isHot && _consecutiveLowFpsSamples < 3) return null;

    final int? nextFps = switch (_currentTargetFps) {
      120 => 60,
      60 => 30,
      _ => null,
    };
    if (nextFps == null) return null;

    _currentTargetFps = nextFps;
    _thermalThrottled = true;
    _consecutiveLowFpsSamples = 0;
    try {
      await _method.invokeMethod<void>('setTargetFps', {'targetFps': nextFps});
    } on MissingPluginException {
      // Ignore on emulator / test hosts.
    }
    return nextFps;
  }

  /// Backwards-compatible wrapper checking whether thermal step-down occurred.
  Future<bool> checkThermalGuard({
    required double actualFps,
    required double deviceTempC,
  }) async {
    final next = await evaluateAdaptiveFps(
      actualFps: actualFps,
      deviceTempC: deviceTempC,
    );
    return next != null;
  }

  Future<void> stopCapture() async {
    try {
      await _method.invokeMethod<void>('stopCapture');
    } on MissingPluginException {
      // No-op when running on non-camera test host.
    }
  }
}
