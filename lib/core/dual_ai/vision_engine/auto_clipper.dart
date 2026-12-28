import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';

import '../../models/enums.dart';

enum ClipTriggerSource { motionEnergySpike, poseReleasePeak, audioBatTransient, bleWearable }

class ClipEvent {
  const ClipEvent({
    required this.clipId,
    required this.durationMs,
    required this.source,
    required this.timestamp,
    this.filePath,
    this.wipedForPrivacy = false,
  });

  final String clipId;
  final int durationMs;
  final ClipTriggerSource source;
  final DateTime timestamp;
  final String? filePath;
  final bool wipedForPrivacy;
}

/// Auto-clipping engine removing dead-time from 1-hour net sessions (~90–100 balls)
/// down to 5–8 minutes of pure action: 3-second bowling clips or 4-second batting clips.
class AutoClipperEngine {
  AutoClipperEngine({
    this.motionThreshold = 0.24,
    this.audioTransientDb = -10.0,
    this.cooldownMs = 3500,
  });

  final double motionThreshold;
  final double audioTransientDb;
  final int cooldownMs;

  int _lastTriggerMs = 0;
  final _clipController = StreamController<ClipEvent>.broadcast();
  Stream<ClipEvent> get clipStream => _clipController.stream;

  /// Returns clip window length in ms based on session mode.
  int clipDurationForMode(SessionMode mode) =>
      mode == SessionMode.battingOnly ? 4000 : 3000;

  /// Evaluates incoming telemetry signals and returns whether to export a ring-buffer clip.
  ClipTriggerSource? shouldTrigger({
    required int nowMs,
    required double motionEnergy,
    required bool poseReleaseDetected,
    required double audioPeakDb,
    required bool bleTrigger,
  }) {
    if (nowMs - _lastTriggerMs < cooldownMs) return null;

    if (bleTrigger) {
      _lastTriggerMs = nowMs;
      return ClipTriggerSource.bleWearable;
    }
    if (poseReleaseDetected) {
      _lastTriggerMs = nowMs;
      return ClipTriggerSource.poseReleasePeak;
    }
    if (audioPeakDb >= audioTransientDb) {
      _lastTriggerMs = nowMs;
      return ClipTriggerSource.audioBatTransient;
    }
    if (motionEnergy >= motionThreshold) {
      _lastTriggerMs = nowMs;
      return ClipTriggerSource.motionEnergySpike;
    }
    return null;
  }

  /// Processes a temporary frame/video clip strictly with try/finally cleanup guarantee
  /// when running in Ephemeral RAM-Only Privacy Mode.
  Future<T> processWithPrivacyGuard<T>({
    required PrivacyMode privacyMode,
    required File? tempClipFile,
    required Future<T> Function() analyzer,
  }) async {
    try {
      return await analyzer();
    } finally {
      if (privacyMode == PrivacyMode.ephemeral &&
          tempClipFile != null &&
          await tempClipFile.exists()) {
        try {
          await tempClipFile.delete();
          debugPrint('[AutoClipper] Ephemeral cleanup wiped ${tempClipFile.path}');
        } catch (e) {
          debugPrint('[AutoClipper] Cleanup error: $e');
        }
      }
    }
  }

  void emitClip(ClipEvent event) => _clipController.add(event);

  void dispose() {
    _clipController.close();
  }
}
