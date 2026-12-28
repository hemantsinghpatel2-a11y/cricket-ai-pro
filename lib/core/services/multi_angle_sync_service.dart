import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import '../models/unified_telemetry.dart';

enum PairingRole { cameraABehindBowler, cameraBSideOn, viewerDisplay }

/// Multi-Angle 2-Phone QR / 6-character code live pairing + broadcast overlay engine.
class MultiAngleSyncService {
  String _sessionCode = _generateSixCode();
  PairingRole role = PairingRole.cameraABehindBowler;
  bool isPaired = false;
  bool broadcastOverlayEnabled = false;
  final List<String> connectedPeers = [];

  final _eventController = StreamController<Map<String, dynamic>>.broadcast();
  Stream<Map<String, dynamic>> get syncEvents => _eventController.stream;

  String get sessionCode => _sessionCode;

  String get qrPayload => jsonEncode({
        'app': 'CricketAIPro',
        'code': _sessionCode,
        'role': role.name,
        'ts': DateTime.now().millisecondsSinceEpoch,
      });

  void regenerateCode() {
    _sessionCode = _generateSixCode();
  }

  bool joinWithCode(String inputCode, {PairingRole peerRole = PairingRole.cameraBSideOn}) {
    final cleaned = inputCode.trim().toUpperCase();
    if (cleaned.length != 6) return false;
    _sessionCode = cleaned;
    isPaired = true;
    final label = '${peerRole.name} ($cleaned)';
    if (!connectedPeers.contains(label)) connectedPeers.add(label);
    _eventController.add({
      'type': 'PEER_JOINED',
      'code': cleaned,
      'role': peerRole.name,
    });
    return true;
  }

  void broadcastLatestBall(UnifiedDeliveryTelemetry telemetry) {
    _eventController.add({
      'type': 'BALL_RESULT',
      'code': _sessionCode,
      'deliveryId': telemetry.deliveryId,
      'speedKph': telemetry.ballFlight.speedKph,
      'length': telemetry.ballFlight.lengthLabel,
      'line': telemetry.ballFlight.lineLabel,
      'drs': telemetry.ballFlight.drs.wickets.label,
    });
  }

  static String _generateSixCode() {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final r = math.Random();
    return List.generate(6, (_) => chars[r.nextInt(chars.length)]).join();
  }

  void dispose() {
    _eventController.close();
  }
}
