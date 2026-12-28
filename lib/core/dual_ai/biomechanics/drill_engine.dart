import '../../models/unified_telemetry.dart';

/// Deterministic offline Root-Cause -> Consequence -> Drill prescription engine.
abstract final class DrillEngine {
  static List<DrillPrescriptionData> generatePrescriptions({
    required PoseTelemetryData pose,
    required BatKinematicsData bat,
    required List<InjuryAlertData> alerts,
  }) {
    final drills = <DrillPrescriptionData>[];

    // Alert-driven spinal / bowling drills
    for (final alert in alerts) {
      switch (alert.alertType) {
        case 'LUMBAR_LATERAL_FLEXION':
          drills.add(
            const DrillPrescriptionData(
              rootCause:
                  'Non-bowling arm pulls down aggressively to the off-side, dragging the trunk past 28° lateral flexion.',
              consequence:
                  'Compresses L4–L5 lumbar facet joints (stress fracture risk) and pulls release wide of off-stump.',
              drillName: 'Wall-Guided Upright Trunk Hold + High Non-Bowling Arm',
              sets: 3,
              reps: 10,
              category: 'Spine Safety',
              videoUrl: 'https://www.youtube.com/results?search_query=cricket+fast+bowling+lateral+flexion+drill',
            ),
          );
        case 'MIXED_ACTION_TORSION':
          drills.add(
            const DrillPrescriptionData(
              rootCause:
                  'Back foot lands side-on while upper torso counter-rotates front-on before front-foot contact.',
              consequence:
                  'Creates torsional shear across lumbar spine and causes inconsistent seam presentation.',
              drillName: 'Target-Line Hip Alignment & Side-On Walk-Through',
              sets: 4,
              reps: 8,
              category: 'Bowling Action',
              videoUrl: 'https://www.youtube.com/results?search_query=cricket+mixed+action+correction+drill',
            ),
          );
        case 'FRONT_KNEE_COLLAPSE':
          drills.add(
            const DrillPrescriptionData(
              rootCause:
                  'Eccentric quad strength deficit causes front knee to buckle >35° under ~8–10x bodyweight landing load.',
              consequence:
                  'Leaks 5–9 km/h of kinetic energy transfer and overloads the patellar tendon.',
              drillName: 'Nordic Drop + Single-Leg Braced Block Landing',
              sets: 3,
              reps: 12,
              category: 'Pace & Power',
              videoUrl: 'https://www.youtube.com/results?search_query=fast+bowling+front+knee+bracing+drill',
            ),
          );
      }
    }

    // Batting biomechanics drills
    if (pose.frontKneeFlexionDeg < 110.0) {
      drills.add(
        const DrillPrescriptionData(
          rootCause:
              'Over-striding drops front-knee angle below 110° and stalls forward weight transfer.',
          consequence:
              'Traps weight on the heel line, reducing reach and late power against fuller lengths.',
          drillName: 'Controlled Half-Stride Drop-Feed Drive',
          sets: 3,
          reps: 15,
          category: 'Batting Base',
          videoUrl: 'https://www.youtube.com/results?search_query=cricket+batting+front+knee+flexion+drill',
        ),
      );
    } else if (pose.frontKneeFlexionDeg > 130.0) {
      drills.add(
        const DrillPrescriptionData(
          rootCause:
              'Locked straight front knee (>130°) during contact limits shock absorption and head dip.',
          consequence:
              'Head rises early through the shot, leading to mistimed aerial splices and top edges.',
          drillName: 'Bent-Knee Tee Drive with Eye-Line Cone Check',
          sets: 3,
          reps: 15,
          category: 'Batting Base',
          videoUrl: 'https://www.youtube.com/results?search_query=cricket+batting+head+position+drill',
        ),
      );
    }

    if (pose.headTiltDeg.abs() > 10.0) {
      drills.add(
        DrillPrescriptionData(
          rootCause:
              'Head falls across toward the off-side by ${pose.headTiltDeg.abs().toStringAsFixed(1)}° right before impact.',
          consequence:
              'Shifts binocular eye-line off the ball plane, exposing the front pad to LBW on straight deliveries.',
          drillName: 'Balanced Head-Still Bobble-Free Underarm Drill',
          sets: 3,
          reps: 18,
          category: 'Head & Eyes',
          videoUrl: 'https://www.youtube.com/results?search_query=cricket+still+head+batting+drill',
        ),
      );
    }

    if (bat.efficiencyPct < 80.0) {
      drills.add(
        DrillPrescriptionData(
          rootCause:
              'Bat reaches peak velocity too early before contact (efficiency ${bat.efficiencyPct.toStringAsFixed(0)}%).',
          consequence:
              'Bat is already decelerating at impact, costing boundary distance and middle-of-bat crispness.',
          drillName: 'Delayed Downswing Top-Hand Whip (4s Video Check)',
          sets: 3,
          reps: 12,
          category: 'Bat Timing',
          videoUrl: 'https://www.youtube.com/results?search_query=cricket+bat+speed+timing+drill',
        ),
      );
    }

    if (drills.isEmpty) {
      drills.add(
        const DrillPrescriptionData(
          rootCause: 'All primary biomechanical corridors are inside optimal green bands.',
          consequence: 'Consistent repeatability under match pressure fatigue is the next edge.',
          drillName: 'Pressure Target Ladder (6 Consecutive Zone Hits)',
          sets: 2,
          reps: 12,
          category: 'Match Readiness',
          videoUrl: 'https://www.youtube.com/results?search_query=cricket+target+consistency+net+drill',
        ),
      );
    }

    return drills;
  }

  /// Role-specific warmup and dynamic mobility routine cards.
  static List<Map<String, String>> warmupRoutine(String role) => switch (role) {
        'Bowler' || 'All-Rounder' => const [
            {'name': 'Thoracic Open-Books', 'dose': '2 × 10 each side'},
            {'name': 'Hip 90/90 Internal Rotation', 'dose': '2 × 8 switches'},
            {'name': 'Single-Leg Pogo Stiffness Hops', 'dose': '3 × 10 reps'},
            {'name': 'Banded Scapular External Rotation', 'dose': '2 × 15 reps'},
          ],
        _ => const [
            {'name': 'World’s Greatest Stretch', 'dose': '2 × 6 each side'},
            {'name': 'Wrist & Forearm Mobility Rolls', 'dose': '60 seconds'},
            {'name': 'Lateral Lunge to Drive Position', 'dose': '2 × 8 each side'},
            {'name': 'Reaction Ball Hand-Eye Warmup', 'dose': '3 × 30 seconds'},
          ],
      };
}
