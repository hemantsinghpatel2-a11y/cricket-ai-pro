import 'dart:convert';
import 'enums.dart';

/// 3D point in meters (cricket pitch coordinate system).
/// X: across pitch (-1.525 m off to +1.525 m leg for RHB, center = 0.0)
/// Y: down pitch (0.0 m bowler popping/stumps to 20.12 m batter stumps)
/// Z: vertical height above ground (0.0 m ground, 0.711 m stump top)
class Vec3 {
  const Vec3(this.x, this.y, this.z);
  final double x;
  final double y;
  final double z;

  Vec3 operator -(Vec3 other) => Vec3(x - other.x, y - other.y, z - other.z);
  Vec3 operator +(Vec3 other) => Vec3(x + other.x, y + other.y, z + other.z);
  Vec3 operator *(double s) => Vec3(x * s, y * s, z * s);

  Map<String, dynamic> toJson() => {'x': x, 'y': y, 'z': z};

  factory Vec3.fromJson(Map<String, dynamic> json) => Vec3(
        (json['x'] as num).toDouble(),
        (json['y'] as num).toDouble(),
        (json['z'] as num).toDouble(),
      );
}

/// 33-keypoint MediaPipe world landmark.
class PoseLandmark3D {
  const PoseLandmark3D({
    required this.index,
    required this.name,
    required this.position,
    required this.visibility,
  });

  final int index;
  final String name;
  final Vec3 position;
  final double visibility;

  Map<String, dynamic> toJson() => {
        'i': index,
        'n': name,
        'x': position.x,
        'y': position.y,
        'z': position.z,
        'v': visibility,
      };

  factory PoseLandmark3D.fromJson(Map<String, dynamic> json) => PoseLandmark3D(
        index: json['i'] as int,
        name: json['n'] as String,
        position: Vec3(
          (json['x'] as num).toDouble(),
          (json['y'] as num).toDouble(),
          (json['z'] as num).toDouble(),
        ),
        visibility: (json['v'] as num).toDouble(),
      );
}

class DrsPrediction {
  const DrsPrediction({
    required this.pitching,
    required this.impact,
    required this.wickets,
    required this.predictedStumpX,
    required this.predictedStumpZ,
    required this.overlapFraction,
    required this.originalDecisionOut,
  });

  final DrsPitching pitching;
  final DrsImpact impact;
  final DrsWickets wickets;
  final double predictedStumpX;
  final double predictedStumpZ;
  final double overlapFraction; // 0.0 to 1.0 of ball diameter
  final bool originalDecisionOut;

  bool get isOut {
    if (pitching == DrsPitching.outsideLeg) return false;
    if (impact == DrsImpact.outsideOff || impact == DrsImpact.outsideLeg) {
      return false;
    }
    return switch (wickets) {
      DrsWickets.hitting => true,
      DrsWickets.missing => false,
      DrsWickets.umpiresCall => originalDecisionOut,
    };
  }

  Map<String, dynamic> toJson() => {
        'pitching': pitching.label,
        'impact': impact.label,
        'wickets': wickets.label,
        'predictedStumpX': predictedStumpX,
        'predictedStumpZ': predictedStumpZ,
        'overlapFraction': overlapFraction,
        'isOut': isOut,
      };
}

class BallFlightMetrics {
  const BallFlightMetrics({
    required this.speedKph,
    required this.swingDeg,
    required this.spinDeg,
    required this.spinRpm,
    required this.releasePos,
    required this.bouncePos,
    required this.stumpCrossPos,
    required this.trajectory3d,
    required this.drs,
    required this.lengthLabel,
    required this.lineLabel,
    required this.ballType,
    required this.feedType,
    this.confidence = 0.94,
  });

  final double speedKph;
  double get speedMph => speedKph * 0.621371;
  final double swingDeg; // + = in-swing, - = out-swing (for RHB)
  final double spinDeg;
  final double spinRpm;
  final Vec3 releasePos;
  final Vec3 bouncePos;
  final Vec3 stumpCrossPos;
  final List<Vec3> trajectory3d;
  final DrsPrediction drs;
  final String lengthLabel; // Yorker / Full / Good / Short
  final String lineLabel; // Wide Off / Off / Middle / Leg / Wide Leg
  final BallType ballType;
  final FeedType feedType;
  final double confidence;

  Map<String, dynamic> toJson() => {
        'speedKph': double.parse(speedKph.toStringAsFixed(1)),
        'speedMph': double.parse(speedMph.toStringAsFixed(1)),
        'swingDeg': double.parse(swingDeg.toStringAsFixed(2)),
        'spinDeg': double.parse(spinDeg.toStringAsFixed(2)),
        'spinRpm': spinRpm.round(),
        'releasePos': releasePos.toJson(),
        'bouncePos': bouncePos.toJson(),
        'stumpCrossPos': stumpCrossPos.toJson(),
        'lengthLabel': lengthLabel,
        'lineLabel': lineLabel,
        'ballType': ballType.label,
        'feedType': feedType.label,
        'drs': drs.toJson(),
        'confidence': confidence,
      };
}

/// All 11 exact live batting metrics required by Module 3.
class BatKinematicsData {
  const BatKinematicsData({
    required this.source,
    required this.maxBatSpeedKph,
    required this.impactBatSpeedKph,
    required this.powerWatts,
    required this.efficiencyPct,
    required this.timeToImpactMs,
    required this.backliftAngleDeg,
    required this.backliftDirDeg,
    required this.downswingAngleDeg,
    required this.downswingDirDeg,
    required this.batFaceAngleDeg,
    required this.followThroughAngleDeg,
    required this.swing3dPoints,
  });

  final String source; // 'ble_sensor' or 'phone_cv'
  final double maxBatSpeedKph; // 1
  final double impactBatSpeedKph; // 2
  final double powerWatts; // 3
  final double efficiencyPct; // 4
  final double timeToImpactMs; // 5
  final double backliftAngleDeg; // 6
  final double backliftDirDeg; // 7
  final double downswingAngleDeg; // 8
  final double downswingDirDeg; // 9
  final double batFaceAngleDeg; // 10 (+ off-side open, - leg-side)
  final double followThroughAngleDeg; // 11
  final List<Swing3dPoint> swing3dPoints;

  Map<String, dynamic> toJson() => {
        'source': source,
        'maxBatSpeedKph': maxBatSpeedKph,
        'impactBatSpeedKph': impactBatSpeedKph,
        'powerWatts': powerWatts,
        'efficiencyPct': efficiencyPct,
        'timeToImpactMs': timeToImpactMs,
        'backliftAngleDeg': backliftAngleDeg,
        'backliftDirDeg': backliftDirDeg,
        'downswingAngleDeg': downswingAngleDeg,
        'downswingDirDeg': downswingDirDeg,
        'batFaceAngleDeg': batFaceAngleDeg,
        'followThroughAngleDeg': followThroughAngleDeg,
      };
}

class Swing3dPoint {
  const Swing3dPoint({
    required this.tip,
    required this.handle,
    required this.phase,
    required this.tMs,
  });

  final Vec3 tip;
  final Vec3 handle;
  final String phase; // backlift, downswing, impact, follow_through
  final double tMs;

  Map<String, dynamic> toJson() => {
        'tip': [tip.x, tip.y, tip.z],
        'handle': [handle.x, handle.y, handle.z],
        'phase': phase,
        't': tMs,
      };
}

class PoseTelemetryData {
  const PoseTelemetryData({
    required this.landmarks,
    required this.stanceScore,
    required this.headTiltDeg,
    required this.eyeSteadinessScore,
    required this.backliftPlaneDeg,
    required this.frontKneeFlexionDeg,
    required this.contactPadOffsetCm,
    required this.runupStrideM,
    required this.approachSpeedKph,
    required this.frontKneeCollapseDeg,
    required this.landingLoadN,
    required this.releaseHeightM,
    required this.lateralTrunkFlexionDeg,
    required this.hipShoulderSepDeg,
    required this.bat5Axis,
    required this.bowl4Axis,
  });

  final List<PoseLandmark3D> landmarks;
  final double stanceScore;
  final double headTiltDeg;
  final double eyeSteadinessScore;
  final double backliftPlaneDeg;
  final double frontKneeFlexionDeg;
  final double contactPadOffsetCm;
  final double runupStrideM;
  final double approachSpeedKph;
  final double frontKneeCollapseDeg;
  final double landingLoadN;
  final double releaseHeightM;
  final double lateralTrunkFlexionDeg;
  final double hipShoulderSepDeg;
  final Map<String, double> bat5Axis;
  final Map<String, double> bowl4Axis;

  Map<String, dynamic> toJson() => {
        'stanceScore': stanceScore,
        'headTiltDeg': headTiltDeg,
        'eyeSteadinessScore': eyeSteadinessScore,
        'backliftPlaneDeg': backliftPlaneDeg,
        'frontKneeFlexionDeg': frontKneeFlexionDeg,
        'contactPadOffsetCm': contactPadOffsetCm,
        'runupStrideM': runupStrideM,
        'approachSpeedKph': approachSpeedKph,
        'frontKneeCollapseDeg': frontKneeCollapseDeg,
        'landingLoadN': landingLoadN,
        'releaseHeightM': releaseHeightM,
        'lateralTrunkFlexionDeg': lateralTrunkFlexionDeg,
        'hipShoulderSepDeg': hipShoulderSepDeg,
        'bat5Axis': bat5Axis,
        'bowl4Axis': bowl4Axis,
      };
}

class InjuryAlertData {
  const InjuryAlertData({
    required this.alertType,
    required this.severity,
    required this.measuredValue,
    required this.thresholdValue,
    required this.unit,
    required this.message,
  });

  final String alertType;
  final AlertSeverity severity;
  final double measuredValue;
  final double thresholdValue;
  final String unit;
  final String message;

  Map<String, dynamic> toJson() => {
        'alertType': alertType,
        'severity': severity.label,
        'measuredValue': measuredValue,
        'thresholdValue': thresholdValue,
        'unit': unit,
        'message': message,
      };
}

class DrillPrescriptionData {
  const DrillPrescriptionData({
    required this.rootCause,
    required this.consequence,
    required this.drillName,
    required this.sets,
    required this.reps,
    required this.category,
    required this.videoUrl,
  });

  final String rootCause;
  final String consequence;
  final String drillName;
  final int sets;
  final int reps;
  final String category;
  final String videoUrl;

  Map<String, dynamic> toJson() => {
        'rootCause': rootCause,
        'consequence': consequence,
        'drillName': drillName,
        'sets': sets,
        'reps': reps,
        'category': category,
        'videoUrl': videoUrl,
      };
}

/// Unified Delivery Telemetry JSON contract connecting Edge Vision (Layer 1)
/// directly to the Inbuilt Voice & Chat AI Coach (Layer 2).
class UnifiedDeliveryTelemetry {
  const UnifiedDeliveryTelemetry({
    required this.deliveryId,
    required this.sessionId,
    required this.timestamp,
    required this.ballFlight,
    required this.pose,
    required this.batKinematics,
    required this.alerts,
    required this.prescriptions,
    this.shotType = 'Unlabeled',
    this.contactQuality = ContactQuality.middled,
    this.wagonAngleDeg = 0.0,
    this.wagonDistPct = 0.0,
    this.clipPath,
    this.clipDurationMs,
    this.hasMeasuredBallSpeed = false,
    this.hasMeasuredPose = false,
    this.hasMeasuredBat = false,
    this.sourceLabel = 'Live Camera',
    this.notes = const [],
  });

  final String deliveryId;
  final String sessionId;
  final DateTime timestamp;
  final BallFlightMetrics ballFlight;
  final PoseTelemetryData pose;
  final BatKinematicsData batKinematics;
  final List<InjuryAlertData> alerts;
  final List<DrillPrescriptionData> prescriptions;
  final String shotType;
  final ContactQuality contactQuality;
  final double wagonAngleDeg;
  final double wagonDistPct;
  final String? clipPath;
  final int? clipDurationMs;
  final bool hasMeasuredBallSpeed;
  final bool hasMeasuredPose;
  final bool hasMeasuredBat;
  final String sourceLabel;
  final List<String> notes;

  UnifiedDeliveryTelemetry copyWith({
    String? clipPath,
    int? clipDurationMs,
    List<String>? notes,
  }) =>
      UnifiedDeliveryTelemetry(
        deliveryId: deliveryId,
        sessionId: sessionId,
        timestamp: timestamp,
        ballFlight: ballFlight,
        pose: pose,
        batKinematics: batKinematics,
        alerts: alerts,
        prescriptions: prescriptions,
        shotType: shotType,
        contactQuality: contactQuality,
        wagonAngleDeg: wagonAngleDeg,
        wagonDistPct: wagonDistPct,
        clipPath: clipPath ?? this.clipPath,
        clipDurationMs: clipDurationMs ?? this.clipDurationMs,
        hasMeasuredBallSpeed: hasMeasuredBallSpeed,
        hasMeasuredPose: hasMeasuredPose,
        hasMeasuredBat: hasMeasuredBat,
        sourceLabel: sourceLabel,
        notes: notes ?? this.notes,
      );

  Map<String, dynamic> toJson() => {
        'deliveryId': deliveryId,
        'sessionId': sessionId,
        'timestamp': timestamp.toIso8601String(),
        'sourceLabel': sourceLabel,
        'clipPath': clipPath,
        'clipDurationMs': clipDurationMs,
        'hasMeasuredBallSpeed': hasMeasuredBallSpeed,
        'hasMeasuredPose': hasMeasuredPose,
        'hasMeasuredBat': hasMeasuredBat,
        'ballFlight': ballFlight.toJson(),
        'pose': pose.toJson(),
        'batKinematics': batKinematics.toJson(),
        'alerts': alerts.map((e) => e.toJson()).toList(),
        'prescriptions': prescriptions.map((e) => e.toJson()).toList(),
        'shotType': shotType,
        'contactQuality': contactQuality.name,
        'wagonAngleDeg': wagonAngleDeg,
        'wagonDistPct': wagonDistPct,
        'notes': notes,
      };

  String toPrettyJson() => const JsonEncoder.withIndent('  ').convert(toJson());
}
