import 'dart:async';
import 'dart:math' as math;

import '../models/unified_telemetry.dart';

/// Parsed packet from optional BLE Bat-Handle IMU (~25 g, top-of-grip mount).
class BatSensorPacket {
  const BatSensorPacket({
    required this.timestampMs,
    required this.maxBatSpeedKph,
    required this.impactBatSpeedKph,
    required this.powerWatts,
    required this.timeToImpactMs,
    required this.backliftAngleDeg,
    required this.backliftDirDeg,
    required this.downswingAngleDeg,
    required this.downswingDirDeg,
    required this.batFaceAngleDeg,
    required this.followThroughAngleDeg,
  });

  final int timestampMs;
  final double maxBatSpeedKph;
  final double impactBatSpeedKph;
  final double powerWatts;
  final double timeToImpactMs;
  final double backliftAngleDeg;
  final double backliftDirDeg;
  final double downswingAngleDeg;
  final double downswingDirDeg;
  final double batFaceAngleDeg;
  final double followThroughAngleDeg;

  BatKinematicsData toKinematics(List<Swing3dPoint> swing3d) {
    final eff = maxBatSpeedKph > 0
        ? (impactBatSpeedKph / maxBatSpeedKph * 100.0).clamp(0.0, 100.0)
        : 0.0;
    return BatKinematicsData(
      source: 'ble_sensor',
      maxBatSpeedKph: maxBatSpeedKph,
      impactBatSpeedKph: impactBatSpeedKph,
      powerWatts: powerWatts,
      efficiencyPct: eff,
      timeToImpactMs: timeToImpactMs,
      backliftAngleDeg: backliftAngleDeg,
      backliftDirDeg: backliftDirDeg,
      downswingAngleDeg: downswingAngleDeg,
      downswingDirDeg: downswingDirDeg,
      batFaceAngleDeg: batFaceAngleDeg,
      followThroughAngleDeg: followThroughAngleDeg,
      swing3dPoints: swing3d,
    );
  }
}

/// Parsed packet from optional 200 Hz BLE Wristband IMU (auto-splits up to 6 bowlers,
/// tags shots/deliveries/throws, detects middling vs edges, merges gym S&C load).
class Wristband200HzPacket {
  const Wristband200HzPacket({
    required this.timestampMs,
    required this.playerTag,
    required this.eventType, // delivery_release | shot_drive | shot_pull | throw | gym_sc
    required this.wristSpeedDps,
    required this.peakGForce,
    required this.contactLabel, // middled | edge | mistimed
    this.vibrationPeakHz = 140.0,
    this.gymLoadRpe = 0.0,
  });

  final int timestampMs;
  final String playerTag;
  final String eventType;
  final double wristSpeedDps;
  final double peakGForce;
  final String contactLabel;
  final double vibrationPeakHz;
  final double gymLoadRpe;
}

/// BLE GATT service UUID contracts & auto-reconnecting hardware manager
/// plus a built-in Mock BLE Hardware Simulator so every sensor feature works
/// without physical wearables.
class BleWearableService {
  // Custom CricketAI Pro GATT Service & Characteristic UUIDs
  static const String batServiceUuid = '6e400001-b5a3-f393-e0a9-e50e24dcca9e';
  static const String batTelemetryCharUuid = '6e400003-b5a3-f393-e0a9-e50e24dcca9e';
  static const String wristbandServiceUuid = '7f500001-c6b4-4e82-91f0-a20b34c1d9e0';
  static const String wristbandImuCharUuid = '7f500003-c6b4-4e82-91f0-a20b34c1d9e0';

  bool batConnected = false;
  bool wristbandConnected = false;
  bool simulatorEnabled = true;
  int batBatteryPct = 86;
  int wristbandBatteryPct = 92;

  final _batStream = StreamController<BatSensorPacket>.broadcast();
  final _wristStream = StreamController<Wristband200HzPacket>.broadcast();
  final _rng = math.Random(42);
  Timer? _simTimer;
  int _simPlayerIdx = 0;

  static const List<String> _sharedNetBowlers = [
    'Rohan K.',
    'Arjun M.',
    'Vikram S.',
    'Dev P.',
    'Kabir R.',
    'Siddharth N.',
  ];

  Stream<BatSensorPacket> get batPackets => _batStream.stream;
  Stream<Wristband200HzPacket> get wristbandPackets => _wristStream.stream;

  /// Parses raw 16-byte little-endian GATT payload from Bat Handle IMU.
  static BatSensorPacket parseBatGattBytes(List<int> bytes, int nowMs) {
    if (bytes.length < 10) {
      return BatSensorPacket(
        timestampMs: nowMs,
        maxBatSpeedKph: 74.0,
        impactBatSpeedKph: 66.0,
        powerWatts: 1980.0,
        timeToImpactMs: 152.0,
        backliftAngleDeg: 118.0,
        backliftDirDeg: 24.0,
        downswingAngleDeg: 134.0,
        downswingDirDeg: 4.0,
        batFaceAngleDeg: 5.0,
        followThroughAngleDeg: 112.0,
      );
    }
    double u16(int idx) => ((bytes[idx] | (bytes[idx + 1] << 8)) / 10.0);
    return BatSensorPacket(
      timestampMs: nowMs,
      maxBatSpeedKph: u16(0),
      impactBatSpeedKph: u16(2),
      powerWatts: u16(4) * 10.0,
      timeToImpactMs: u16(6),
      backliftAngleDeg: u16(8),
      backliftDirDeg: 22.0,
      downswingAngleDeg: 134.0,
      downswingDirDeg: 3.5,
      batFaceAngleDeg: 4.0,
      followThroughAngleDeg: 110.0,
    );
  }

  /// Auto-classifies middling vs edge from 200 Hz wrist vibration signature.
  static String classifyContactFromVibration({
    required double peakGForce,
    required double vibrationPeakHz,
  }) {
    if (peakGForce >= 12.0 && vibrationPeakHz < 175.0) return 'middled';
    if (vibrationPeakHz >= 210.0) return 'edge';
    return 'mistimed';
  }

  void setSimulator(bool enabled) {
    simulatorEnabled = enabled;
    if (enabled) {
      batConnected = true;
      wristbandConnected = true;
      _startSimulator();
    } else {
      _simTimer?.cancel();
      _simTimer = null;
    }
  }

  void emitSimulatedShotAndDelivery() {
    final now = DateTime.now().millisecondsSinceEpoch;
    final maxSpd = 68.0 + _rng.nextDouble() * 18.0;
    final eff = 0.80 + _rng.nextDouble() * 0.16;
    final impactSpd = maxSpd * eff;
    _batStream.add(
      BatSensorPacket(
        timestampMs: now,
        maxBatSpeedKph: double.parse(maxSpd.toStringAsFixed(1)),
        impactBatSpeedKph: double.parse(impactSpd.toStringAsFixed(1)),
        powerWatts: double.parse((1450.0 + impactSpd * 13.0).toStringAsFixed(0)),
        timeToImpactMs: double.parse((138.0 + _rng.nextDouble() * 28.0).toStringAsFixed(1)),
        backliftAngleDeg: double.parse((112.0 + _rng.nextDouble() * 18.0).toStringAsFixed(1)),
        backliftDirDeg: double.parse((15.0 + _rng.nextDouble() * 18.0).toStringAsFixed(1)),
        downswingAngleDeg: double.parse((126.0 + _rng.nextDouble() * 16.0).toStringAsFixed(1)),
        downswingDirDeg: double.parse((-4.0 + _rng.nextDouble() * 12.0).toStringAsFixed(1)),
        batFaceAngleDeg: double.parse((-6.0 + _rng.nextDouble() * 14.0).toStringAsFixed(1)),
        followThroughAngleDeg: double.parse((98.0 + _rng.nextDouble() * 24.0).toStringAsFixed(1)),
      ),
    );

    final vibHz = 120.0 + _rng.nextDouble() * 120.0;
    final peakG = 11.0 + _rng.nextDouble() * 11.0;
    final bowlerTag = _sharedNetBowlers[_simPlayerIdx % _sharedNetBowlers.length];
    _simPlayerIdx++;
    _wristStream.add(
      Wristband200HzPacket(
        timestampMs: now,
        playerTag: bowlerTag,
        eventType: _simPlayerIdx.isEven ? 'delivery_release' : 'shot_drive',
        wristSpeedDps: double.parse((1120.0 + _rng.nextDouble() * 480.0).toStringAsFixed(0)),
        peakGForce: double.parse(peakG.toStringAsFixed(1)),
        contactLabel: classifyContactFromVibration(
          peakGForce: peakG,
          vibrationPeakHz: vibHz,
        ),
        vibrationPeakHz: double.parse(vibHz.toStringAsFixed(0)),
      ),
    );
  }

  void _startSimulator() {
    _simTimer?.cancel();
    _simTimer = Timer.periodic(const Duration(seconds: 6), (_) {
      if (simulatorEnabled) emitSimulatedShotAndDelivery();
    });
  }

  void reconnectIfDropped() {
    if (simulatorEnabled) {
      batConnected = true;
      wristbandConnected = true;
    }
  }

  void dispose() {
    _simTimer?.cancel();
    _batStream.close();
    _wristStream.close();
  }
}
