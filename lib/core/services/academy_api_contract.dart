import '../models/enums.dart';

/// Definition of each of the 6 AI-judged Legend Skill Challenges.
class LegendChallenge {
  const LegendChallenge({
    required this.id,
    required this.name,
    required this.legend,
    required this.description,
    required this.targetZoneLabel,
    required this.targetHits,
    required this.toleranceCm,
    required this.targetX,
    required this.targetY,
    required this.accentHex,
  });

  final String id;
  final String name;
  final String legend;
  final String description;
  final String targetZoneLabel;
  final int targetHits;
  final double toleranceCm;
  final double targetX; // meters from middle stump (-off, +leg)
  final double targetY; // meters from bowler stumps
  final int accentHex;

  static const List<LegendChallenge> all = [
    LegendChallenge(
      id: 'mcgrath_metronome',
      name: "McGrath's Metronome",
      legend: 'Glenn McGrath',
      description: 'Hit the top of off-stump corridor 6 times in a row.',
      targetZoneLabel: 'Top of Off • Good Length',
      targetHits: 6,
      toleranceCm: 12.0,
      targetX: -0.14,
      targetY: 14.5,
      accentHex: 0xFF00E676,
    ),
    LegendChallenge(
      id: 'ambrose_corridor',
      name: "Ambrose's Corridor",
      legend: 'Curtly Ambrose',
      description: 'Steep bounce in the fourth-stump channel outside off.',
      targetZoneLabel: '4th Stump • Back of Length',
      targetHits: 6,
      toleranceCm: 14.0,
      targetX: -0.24,
      targetY: 12.8,
      accentHex: 0xFF00D4FF,
    ),
    LegendChallenge(
      id: 'malinga_blockhole',
      name: "Malinga's Wide Blockhole",
      legend: 'Lasith Malinga',
      description: 'Nail the toe-crushing wide yorker zone consecutively.',
      targetZoneLabel: 'Wide Yorker • 18.8–19.6 m',
      targetHits: 6,
      toleranceCm: 11.0,
      targetX: -0.32,
      targetY: 19.1,
      accentHex: 0xFFFFB300,
    ),
    LegendChallenge(
      id: 'murali_offbreak',
      name: "Murali's Off-Break",
      legend: 'Muttiah Muralitharan',
      description: 'Land outside off and turn sharply back into middle/off.',
      targetZoneLabel: 'Turn > 3.5° into Stumps',
      targetHits: 6,
      toleranceCm: 15.0,
      targetX: -0.26,
      targetY: 15.6,
      accentHex: 0xFFA855F7,
    ),
    LegendChallenge(
      id: 'kumble_flipper',
      name: "Kumble's Flipper",
      legend: 'Anil Kumble',
      description: 'Fast skidding trajectory darting into middle & off.',
      targetZoneLabel: '95+ kph Skidder • Full-Good',
      targetHits: 6,
      toleranceCm: 13.0,
      targetX: -0.06,
      targetY: 15.9,
      accentHex: 0xFFFF3D57,
    ),
    LegendChallenge(
      id: 'warne_century',
      name: "Warne's Ball of the Century",
      legend: 'Shane Warne',
      description: 'Drift outside leg stump and rip sharply past off.',
      targetZoneLabel: 'Outside Leg → Off Stump',
      targetHits: 6,
      toleranceCm: 16.0,
      targetX: 0.28,
      targetY: 15.3,
      accentHex: 0xFF38BDF8,
    ),
  ];
}

/// Companion Web Dashboard REST API endpoint specification.
abstract final class AcademyApiContract {
  static const String baseUrl = 'https://api.cricketai.pro/v1';

  static const Map<String, String> endpoints = {
    'GET /academies/:id/roster': 'Squad roster with verified pace & workload badges',
    'GET /academies/:id/credits': 'Pooled Academy AI clip credit balance & expiry',
    'POST /sessions/sync': 'Encrypted sync of auto-clipped deliveries & telemetry JSON',
    'GET /players/:id/passport': 'Public Digital Passport scouting profile payload',
    'POST /reports/bulk-pdf': 'Generate squad PDF scorecards for coach distribution',
    'GET /leaderboards/skills': 'Global & club rankings across the 6 Legend Skills',
  };

  static const List<SubscriptionTier> academyPlans = [
    SubscriptionTier.academyStarter,
    SubscriptionTier.academyGrowth,
    SubscriptionTier.academyPro,
    SubscriptionTier.academyElite,
  ];
}
