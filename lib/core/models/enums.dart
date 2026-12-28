/// Core enums and sealed classes for CricketAI Pro.
library;

enum PlayerRole {
  batter('Batter'),
  bowler('Bowler'),
  allRounder('All-Rounder'),
  wicketKeeper('Wicket-Keeper'),
  coach('Coach / Analyst');

  const PlayerRole(this.label);
  final String label;
}

enum BattingHand {
  right('RHB'),
  left('LHB');

  const BattingHand(this.label);
  final String label;
}

enum BowlingArm {
  right('Right-Arm'),
  left('Left-Arm');

  const BowlingArm(this.label);
  final String label;
}

enum BowlingAngle {
  overTheWicket('Over the Wicket'),
  aroundTheWicket('Around the Wicket');

  const BowlingAngle(this.label);
  final String label;
}

enum BowlingStyle {
  fast('Fast / Express'),
  fastMedium('Fast-Medium'),
  medium('Medium'),
  offSpin('Off-Spin'),
  legSpin('Leg-Spin'),
  leftArmOrthodox('Left-Arm Orthodox'),
  leftArmWrist('Left-Arm Wrist');

  const BowlingStyle(this.label);
  final String label;
}

enum BallType {
  leatherRed('Leather (Red)', 0.071, 0.156, 0.45),
  leatherWhite('Leather (White)', 0.071, 0.156, 0.45),
  leatherPink('Leather (Pink)', 0.071, 0.156, 0.45),
  hardTennisYellow('Hard-Tennis (Yellow)', 0.067, 0.100, 0.55),
  hardTennisGreen('Hard-Tennis (Green)', 0.067, 0.100, 0.55),
  hardTennisRed('Hard-Tennis (Red)', 0.067, 0.100, 0.55);

  const BallType(
    this.label,
    this.diameterM,
    this.massKg,
    this.dragCoefficient,
  );
  final String label;
  final double diameterM;
  final double massKg;
  final double dragCoefficient;

  bool get isTennis => name.startsWith('hardTennis');
}

enum AppLanguage {
  english('en', 'English', 'en-IN'),
  hindi('hi', 'हिन्दी', 'hi-IN'),
  hinglish('hinglish', 'Hinglish', 'en-IN');

  const AppLanguage(this.code, this.label, this.ttsLocale);
  final String code;
  final String label;
  final String ttsLocale;

  static AppLanguage fromCode(String code) => AppLanguage.values.firstWhere(
        (e) => e.code == code,
        orElse: () => AppLanguage.english,
      );
}

enum PrivacyMode {
  ephemeral('Ephemeral RAM-Only', 'Processes in RAM & immediately wipes video'),
  cloudSync('Cloud Sync', 'Encrypted backup of auto-clips & analytics');

  const PrivacyMode(this.label, this.description);
  final String label;
  final String description;
}

enum SubscriptionTier {
  freeSolo('Free Solo', '\$0', 300),
  proSolo('Pro Solo', '\$14.99/mo', -1),
  academyStarter('Academy Starter', '\$149/yr', 5000),
  academyGrowth('Academy Growth', '\$249/yr', 10000),
  academyPro('Academy Pro', '\$499/yr', 25000),
  academyElite('Academy Elite', '\$749/yr', 50000);

  const SubscriptionTier(this.label, this.priceLabel, this.clipLimit);
  final String label;
  final String priceLabel;
  final int clipLimit; // -1 = unlimited
}

enum SessionMode {
  fullTracking('Full Ball-Tracking', '6 stumps • 4–6 m behind bowler'),
  battingOnly('Batting-Only', '3 stumps • 1–2 m behind feeder'),
  sideOnSpineLoad('Side-On Spine Load', 'Landscape perpendicular view'),
  matchDrs('Match & DRS', 'Broadcast overlay + LBW tracking');

  const SessionMode(this.label, this.guidance);
  final String label;
  final String guidance;
}

enum FeedType {
  liveBowler('Live Bowler'),
  sidearm('Sidearm Thrower'),
  bowlingMachine('Bowling Machine');

  const FeedType(this.label);
  final String label;
}

enum DrsPitching {
  outsideOff('OUTSIDE OFF'),
  inLine('IN LINE'),
  outsideLeg('OUTSIDE LEG');

  const DrsPitching(this.label);
  final String label;
}

enum DrsImpact {
  inLine('IN LINE'),
  outsideOff('OUTSIDE OFF'),
  outsideLeg('OUTSIDE LEG');

  const DrsImpact(this.label);
  final String label;
}

enum DrsWickets {
  hitting('HITTING'),
  umpiresCall("UMPIRE'S CALL"),
  missing('MISSING');

  const DrsWickets(this.label);
  final String label;
}

enum AlertSeverity {
  low('LOW'),
  moderate('MODERATE'),
  high('HIGH'),
  critical('CRITICAL');

  const AlertSeverity(this.label);
  final String label;
}

enum LoftType { ground, aerial }

enum FootworkType { frontFoot, backFoot, crease }

enum ShotIntent { attacking, defensive, rotation }

enum ContactQuality { middled, edge, mistimed, leave, beaten }

enum WearableDeviceType { batHandleImu, wristband200Hz }

/// Sealed class describing dual-mode tracking sources.
sealed class TrackingSource {
  const TrackingSource();
}

final class BleHardwareSource extends TrackingSource {
  const BleHardwareSource({required this.deviceId, required this.sampleRateHz});
  final String deviceId;
  final int sampleRateHz;
}

final class PhoneCvFallbackSource extends TrackingSource {
  const PhoneCvFallbackSource({required this.fps});
  final int fps;
}

/// Sealed result for the Offline vs Cloud Dual-AI Coach routing.
sealed class CoachReply {
  const CoachReply(this.text, this.sourceLabel);
  final String text;
  final String sourceLabel;
}

final class GeminiCoachReply extends CoachReply {
  const GeminiCoachReply(String text) : super(text, 'Gemini AI Coach');
}

final class OfflineCoachReply extends CoachReply {
  const OfflineCoachReply(String text) : super(text, 'Offline Edge Coach');
}
