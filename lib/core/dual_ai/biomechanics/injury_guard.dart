import '../../models/enums.dart';
import '../../models/unified_telemetry.dart';

/// Clinical Injury & Spinal Load Guard for bowlers and batters.
abstract final class InjuryGuard {
  static const double lumbarSideBendThresholdDeg = 28.0;
  static const double lumbarSideBendCriticalDeg = 30.0;
  static const double kneeCollapseThresholdDeg = 35.0;
  static const double mixedActionThresholdDeg = 30.0;
  static const double paceDropFatiguePct = 8.0;
  static const int dailyBallCapYouth = 36;
  static const int dailyBallCapSenior = 60;

  /// Evaluates pose telemetry + optional workload context and emits clinical alerts.
  static List<InjuryAlertData> evaluatePose({
    required PoseTelemetryData pose,
    double? sessionBaselineSpeedKph,
    double? currentSpeedKph,
    int dailyBallsBowled = 0,
    bool isYouth = false,
  }) {
    final alerts = <InjuryAlertData>[];

    // 1. Lateral Trunk Flexion (Lumbar Stress Fracture / Spondylolysis risk)
    final absFlex = pose.lateralTrunkFlexionDeg.abs();
    if (absFlex > lumbarSideBendThresholdDeg) {
      final isCritical = absFlex >= lumbarSideBendCriticalDeg;
      alerts.add(
        InjuryAlertData(
          alertType: 'LUMBAR_LATERAL_FLEXION',
          severity: isCritical ? AlertSeverity.critical : AlertSeverity.high,
          measuredValue: double.parse(absFlex.toStringAsFixed(1)),
          thresholdValue: lumbarSideBendThresholdDeg,
          unit: '°',
          message:
              'Lateral trunk side-bend reached ${absFlex.toStringAsFixed(1)}° (limit $lumbarSideBendThresholdDeg°). High lumbar stress-fracture risk — keep trunk upright through crease.',
        ),
      );
    }

    // 2. Mixed-Action / Hip-Shoulder Counter-Rotation
    if (pose.hipShoulderSepDeg > mixedActionThresholdDeg) {
      alerts.add(
        InjuryAlertData(
          alertType: 'MIXED_ACTION_TORSION',
          severity: pose.hipShoulderSepDeg > 40.0
              ? AlertSeverity.critical
              : AlertSeverity.high,
          measuredValue: double.parse(pose.hipShoulderSepDeg.toStringAsFixed(1)),
          thresholdValue: mixedActionThresholdDeg,
          unit: '°',
          message:
              'Hip-shoulder counter-rotation at ${pose.hipShoulderSepDeg.toStringAsFixed(1)}° (limit $mixedActionThresholdDeg°). Align hips and shoulders side-on or front-on to eliminate spinal shear.',
        ),
      );
    }

    // 3. Front-Knee Collapse (Bowling pace leak & patellar tendon load)
    if (pose.frontKneeCollapseDeg > kneeCollapseThresholdDeg) {
      alerts.add(
        InjuryAlertData(
          alertType: 'FRONT_KNEE_COLLAPSE',
          severity: AlertSeverity.moderate,
          measuredValue:
              double.parse(pose.frontKneeCollapseDeg.toStringAsFixed(1)),
          thresholdValue: kneeCollapseThresholdDeg,
          unit: '°',
          message:
              'Front knee collapsed by ${pose.frontKneeCollapseDeg.toStringAsFixed(1)}° (limit $kneeCollapseThresholdDeg°). Bracing loss leaks pace and increases patellar tendon strain.',
        ),
      );
    }

    // 4. Pace-drop Fatigue Indicator (>8% speed drop)
    if (sessionBaselineSpeedKph != null &&
        currentSpeedKph != null &&
        sessionBaselineSpeedKph > 0) {
      final dropPct = ((sessionBaselineSpeedKph - currentSpeedKph) /
              sessionBaselineSpeedKph) *
          100.0;
      if (dropPct > paceDropFatiguePct) {
        alerts.add(
          InjuryAlertData(
            alertType: 'FATIGUE_PACE_DROP',
            severity: AlertSeverity.moderate,
            measuredValue: double.parse(dropPct.toStringAsFixed(1)),
            thresholdValue: paceDropFatiguePct,
            unit: '%',
            message:
                'Pace dropped ${dropPct.toStringAsFixed(1)}% vs spell baseline (${currentSpeedKph.toStringAsFixed(1)} vs ${sessionBaselineSpeedKph.toStringAsFixed(1)} km/h). Consider ending spell to protect form.',
          ),
        );
      }
    }

    // 5. Daily Over-Bowling Cap
    final cap = isYouth ? dailyBallCapYouth : dailyBallCapSenior;
    if (dailyBallsBowled > cap) {
      alerts.add(
        InjuryAlertData(
          alertType: 'WORKLOAD_CAP_EXCEEDED',
          severity: AlertSeverity.high,
          measuredValue: dailyBallsBowled.toDouble(),
          thresholdValue: cap.toDouble(),
          unit: 'balls',
          message:
              'Daily bowling workload ($dailyBallsBowled balls) exceeded safe cap ($cap balls). Switch to batting or recovery mobility.',
        ),
      );
    }

    return alerts;
  }
}
