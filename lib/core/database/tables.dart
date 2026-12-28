import 'package:drift/drift.dart';

/// 1. users
@TableIndex(name: 'idx_users_role', columns: {#role})
class Users extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get role => text()();
  TextColumn get battingHand => text()();
  TextColumn get bowlingArm => text()();
  TextColumn get bowlingStyle => text()();
  TextColumn get preferredBallType => text()();
  RealColumn get bodyMassKg => real().withDefault(const Constant(72.0))();
  TextColumn get language => text().withDefault(const Constant('en'))();
  TextColumn get privacyMode => text().withDefault(const Constant('ephemeral'))();
  TextColumn get subscriptionTier => text().withDefault(const Constant('proSolo'))();
  IntColumn get streakCount => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

/// 2. sessions
@TableIndex(name: 'idx_sessions_user', columns: {#userId, #startedAt})
class Sessions extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text().references(Users, #id)();
  TextColumn get academyId => text().nullable()();
  TextColumn get mode => text()();
  TextColumn get feedType => text()();
  TextColumn get ballType => text()();
  IntColumn get fps => integer().withDefault(const Constant(120))();
  RealColumn get tripodHeightM => real().withDefault(const Constant(1.5))();
  RealColumn get tripodDistM => real().withDefault(const Constant(5.0))();
  TextColumn get homographyMatrixJson => text().withDefault(const Constant('[]'))();
  DateTimeColumn get startedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get endedAt => dateTime().nullable()();
  DateTimeColumn get syncedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// 3. deliveries
@TableIndex(name: 'idx_deliveries_session', columns: {#sessionId, #createdAt})
class Deliveries extends Table {
  TextColumn get id => text()();
  TextColumn get sessionId => text().references(Sessions, #id)();
  TextColumn get bowlerId => text().nullable()();
  TextColumn get batterId => text().nullable()();
  TextColumn get clipPath => text().nullable()();
  IntColumn get durationMs => integer().withDefault(const Constant(3000))();
  RealColumn get speedKph => real()();
  RealColumn get swingDeg => real().withDefault(const Constant(0.0))();
  RealColumn get spinDeg => real().withDefault(const Constant(0.0))();
  RealColumn get spinRpm => real().withDefault(const Constant(0.0))();
  RealColumn get releaseX => real()();
  RealColumn get releaseY => real()();
  RealColumn get releaseZ => real()();
  RealColumn get bounceX => real()();
  RealColumn get bounceY => real()();
  RealColumn get stumpX => real()();
  RealColumn get stumpY => real()();
  TextColumn get trajectory3dJson => text().withDefault(const Constant('[]'))();
  TextColumn get drsPitching => text().withDefault(const Constant('IN LINE'))();
  TextColumn get drsImpact => text().withDefault(const Constant('IN LINE'))();
  TextColumn get drsWickets => text().withDefault(const Constant('HITTING'))();
  TextColumn get shotType => text().withDefault(const Constant('Cover Drive'))();
  TextColumn get shotOutcome => text().withDefault(const Constant('4'))();
  RealColumn get wagonAngleDeg => real().withDefault(const Constant(40.0))();
  RealColumn get wagonDistPct => real().withDefault(const Constant(0.75))();
  TextColumn get loftType => text().withDefault(const Constant('ground'))();
  TextColumn get footworkType => text().withDefault(const Constant('frontFoot'))();
  TextColumn get shotIntent => text().withDefault(const Constant('attacking'))();
  TextColumn get contactQuality => text().withDefault(const Constant('middled'))();
  RealColumn get confidenceScore => real().withDefault(const Constant(0.92))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

/// 4. pose_telemetry
@TableIndex(name: 'idx_pose_delivery', columns: {#deliveryId})
class PoseTelemetryTable extends Table {
  TextColumn get id => text()();
  TextColumn get deliveryId => text().references(Deliveries, #id)();
  TextColumn get keypoints3dJson => text().withDefault(const Constant('[]'))();
  RealColumn get stanceScore => real()();
  RealColumn get headTiltDeg => real()();
  RealColumn get eyeSteadinessScore => real()();
  RealColumn get backliftPlaneDeg => real()();
  RealColumn get frontKneeFlexionDeg => real()();
  RealColumn get contactPadOffsetCm => real()();
  RealColumn get runupStrideM => real()();
  RealColumn get approachSpeedKph => real()();
  RealColumn get frontKneeCollapseDeg => real()();
  RealColumn get landingLoadNEst => real()();
  RealColumn get releaseHeightM => real()();
  RealColumn get lateralTrunkFlexionDeg => real()();
  RealColumn get hipShoulderSepDeg => real()();
  TextColumn get bat5AxisJson => text().withDefault(const Constant('{}'))();
  TextColumn get bowl4AxisJson => text().withDefault(const Constant('{}'))();

  @override
  Set<Column> get primaryKey => {id};
}

/// 5. bat_kinematics (all 11 exact metrics + 3D swing trajectory)
@TableIndex(name: 'idx_bat_delivery', columns: {#deliveryId})
class BatKinematicsTable extends Table {
  TextColumn get id => text()();
  TextColumn get deliveryId => text().references(Deliveries, #id)();
  TextColumn get source => text().withDefault(const Constant('phone_cv'))();
  RealColumn get maxBatSpeedKph => real()();
  RealColumn get impactBatSpeedKph => real()();
  RealColumn get powerWatts => real()();
  RealColumn get efficiencyPct => real()();
  RealColumn get timeToImpactMs => real()();
  RealColumn get backliftAngleDeg => real()();
  RealColumn get backliftDirDeg => real()();
  RealColumn get downswingAngleDeg => real()();
  RealColumn get downswingDirDeg => real()();
  RealColumn get batFaceAngleDeg => real()();
  RealColumn get followThroughAngleDeg => real()();
  TextColumn get swing3dPointsJson => text().withDefault(const Constant('[]'))();

  @override
  Set<Column> get primaryKey => {id};
}

/// 6. injury_alerts
@TableIndex(name: 'idx_alerts_user', columns: {#userId, #createdAt})
class InjuryAlerts extends Table {
  TextColumn get id => text()();
  TextColumn get deliveryId => text().references(Deliveries, #id)();
  TextColumn get userId => text().references(Users, #id)();
  TextColumn get alertType => text()();
  TextColumn get severity => text()();
  RealColumn get measuredValue => real()();
  RealColumn get thresholdValue => real()();
  TextColumn get message => text()();
  BoolColumn get acknowledged => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

/// 7. drill_prescriptions
@TableIndex(name: 'idx_drills_user', columns: {#userId, #completed})
class DrillPrescriptions extends Table {
  TextColumn get id => text()();
  TextColumn get deliveryId => text().references(Deliveries, #id)();
  TextColumn get userId => text().references(Users, #id)();
  TextColumn get rootCause => text()();
  TextColumn get consequence => text()();
  TextColumn get drillName => text()();
  IntColumn get sets => integer()();
  IntColumn get reps => integer()();
  TextColumn get category => text()();
  TextColumn get videoUrl => text()();
  BoolColumn get completed => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

/// 8. wearable_events
@TableIndex(name: 'idx_wearable_session', columns: {#sessionId, #timestampMs})
class WearableEvents extends Table {
  TextColumn get id => text()();
  TextColumn get sessionId => text().references(Sessions, #id)();
  TextColumn get userId => text().references(Users, #id)();
  TextColumn get deviceType => text()();
  TextColumn get eventType => text()();
  IntColumn get timestampMs => integer()();
  RealColumn get wristSpeedDps => real().withDefault(const Constant(0.0))();
  RealColumn get peakGForce => real().withDefault(const Constant(0.0))();
  TextColumn get contactLabel => text().withDefault(const Constant('middled'))();
  RealColumn get gymLoadRpe => real().withDefault(const Constant(0.0))();

  @override
  Set<Column> get primaryKey => {id};
}

/// 9. coach_notes
@TableIndex(name: 'idx_notes_delivery', columns: {#deliveryId})
class CoachNotes extends Table {
  TextColumn get id => text()();
  TextColumn get deliveryId => text().references(Deliveries, #id)();
  TextColumn get authorId => text()();
  IntColumn get frameMs => integer().withDefault(const Constant(0))();
  TextColumn get drawingsJson => text().withDefault(const Constant('[]'))();
  TextColumn get voiceNotePath => text().nullable()();
  TextColumn get textNote => text().withDefault(const Constant(''))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

/// 10. skill_attempts
@TableIndex(name: 'idx_skills_user', columns: {#userId, #skillId})
class SkillAttempts extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text().references(Users, #id)();
  TextColumn get skillId => text()();
  IntColumn get consecutiveHits => integer()();
  IntColumn get targetHits => integer().withDefault(const Constant(6))();
  BoolColumn get passed => boolean().withDefault(const Constant(false))();
  RealColumn get bestAccuracyCm => real()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

/// 11. ai_coach_messages
@TableIndex(name: 'idx_coach_msgs_user', columns: {#userId, #createdAt})
class AiCoachMessages extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text().references(Users, #id)();
  TextColumn get sessionId => text().nullable()();
  TextColumn get role => text()(); // user | assistant | system
  TextColumn get content => text()();
  TextColumn get language => text().withDefault(const Constant('en'))();
  TextColumn get audioPath => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

/// 12. academies
class Academies extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get ownerId => text().references(Users, #id)();
  TextColumn get planTier => text()();
  IntColumn get memberLimit => integer()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

/// 13. academy_credits
class AcademyCredits extends Table {
  TextColumn get id => text()();
  TextColumn get academyId => text().references(Academies, #id)();
  IntColumn get clipsQuota => integer()();
  IntColumn get clipsUsed => integer().withDefault(const Constant(0))();
  DateTimeColumn get expiresAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
