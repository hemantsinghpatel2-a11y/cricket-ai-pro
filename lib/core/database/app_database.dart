import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [
  Users,
  Sessions,
  Deliveries,
  PoseTelemetryTable,
  BatKinematicsTable,
  InjuryAlerts,
  DrillPrescriptions,
  WearableEvents,
  CoachNotes,
  SkillAttempts,
  AiCoachMessages,
  Academies,
  AcademyCredits,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  /// Convenient in-memory database constructor for unit & widget tests.
  factory AppDatabase.inMemory() => AppDatabase(NativeDatabase.memory());

  @override
  int get schemaVersion => 1;

  // --- Users ---
  Future<List<User>> getAllUsers() => select(users).get();

  Future<User?> getUserById(String id) =>
      (select(users)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<void> upsertUser(UsersCompanion entry) =>
      into(users).insertOnConflictUpdate(entry);

  // --- Sessions ---
  Future<List<Session>> getSessionsForUser(String userId) =>
      (select(sessions)
            ..where((t) => t.userId.equals(userId))
            ..orderBy([(t) => OrderingTerm.desc(t.startedAt)]))
          .get();

  Future<void> insertSession(SessionsCompanion entry) =>
      into(sessions).insertOnConflictUpdate(entry);

  // --- Deliveries ---
  Future<List<Delivery>> getDeliveriesForSession(String sessionId) =>
      (select(deliveries)
            ..where((t) => t.sessionId.equals(sessionId))
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .get();

  Future<List<Delivery>> getRecentDeliveries({int limit = 60}) =>
      (select(deliveries)
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)])
            ..limit(limit))
          .get();

  Future<void> insertDelivery(DeliveriesCompanion entry) =>
      into(deliveries).insertOnConflictUpdate(entry);

  // --- Pose Telemetry ---
  Future<PoseTelemetryTableData?> getPoseForDelivery(String deliveryId) =>
      (select(poseTelemetryTable)..where((t) => t.deliveryId.equals(deliveryId)))
          .getSingleOrNull();

  Future<void> insertPose(PoseTelemetryTableCompanion entry) =>
      into(poseTelemetryTable).insertOnConflictUpdate(entry);

  // --- Bat Kinematics ---
  Future<BatKinematicsTableData?> getBatKinematicsForDelivery(
          String deliveryId) =>
      (select(batKinematicsTable)..where((t) => t.deliveryId.equals(deliveryId)))
          .getSingleOrNull();

  Future<void> insertBatKinematics(BatKinematicsTableCompanion entry) =>
      into(batKinematicsTable).insertOnConflictUpdate(entry);

  // --- Injury Alerts ---
  Future<List<InjuryAlert>> getAlertsForUser(String userId) =>
      (select(injuryAlerts)
            ..where((t) => t.userId.equals(userId))
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .get();

  Future<void> insertAlert(InjuryAlertsCompanion entry) =>
      into(injuryAlerts).insertOnConflictUpdate(entry);

  Future<void> acknowledgeAlert(String alertId) =>
      (update(injuryAlerts)..where((t) => t.id.equals(alertId)))
          .write(const InjuryAlertsCompanion(acknowledged: Value(true)));

  // --- Drill Prescriptions ---
  Future<List<DrillPrescription>> getDrillsForUser(String userId) =>
      (select(drillPrescriptions)
            ..where((t) => t.userId.equals(userId))
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .get();

  Future<void> insertDrill(DrillPrescriptionsCompanion entry) =>
      into(drillPrescriptions).insertOnConflictUpdate(entry);

  Future<void> toggleDrillCompleted(String drillId, bool completed) =>
      (update(drillPrescriptions)..where((t) => t.id.equals(drillId)))
          .write(DrillPrescriptionsCompanion(completed: Value(completed)));

  // --- Wearable Events ---
  Future<List<WearableEvent>> getWearableEvents(String sessionId) =>
      (select(wearableEvents)
            ..where((t) => t.sessionId.equals(sessionId))
            ..orderBy([(t) => OrderingTerm.asc(t.timestampMs)]))
          .get();

  Future<void> insertWearableEvent(WearableEventsCompanion entry) =>
      into(wearableEvents).insertOnConflictUpdate(entry);

  // --- Coach Notes ---
  Future<List<CoachNote>> getNotesForDelivery(String deliveryId) =>
      (select(coachNotes)
            ..where((t) => t.deliveryId.equals(deliveryId))
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .get();

  Future<void> insertCoachNote(CoachNotesCompanion entry) =>
      into(coachNotes).insertOnConflictUpdate(entry);

  // --- Skill Attempts ---
  Future<List<SkillAttempt>> getSkillAttempts(String userId) =>
      (select(skillAttempts)
            ..where((t) => t.userId.equals(userId))
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .get();

  Future<void> insertSkillAttempt(SkillAttemptsCompanion entry) =>
      into(skillAttempts).insertOnConflictUpdate(entry);

  // --- AI Coach Messages ---
  Future<List<AiCoachMessage>> getCoachMessages(String userId) =>
      (select(aiCoachMessages)
            ..where((t) => t.userId.equals(userId))
            ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
          .get();

  Future<void> insertCoachMessage(AiCoachMessagesCompanion entry) =>
      into(aiCoachMessages).insertOnConflictUpdate(entry);

  // --- Academies & Credits ---
  Future<List<Academy>> getAcademies() => select(academies).get();

  Future<AcademyCredit?> getCreditsForAcademy(String academyId) =>
      (select(academyCredits)..where((t) => t.academyId.equals(academyId)))
          .getSingleOrNull();

  Future<void> insertAcademy(AcademiesCompanion entry) =>
      into(academies).insertOnConflictUpdate(entry);

  Future<void> insertAcademyCredit(AcademyCreditsCompanion entry) =>
      into(academyCredits).insertOnConflictUpdate(entry);

  /// Wipes all local data (used by Privacy "Full Data Wipe" control).
  Future<void> wipeAllData() => transaction(() async {
        await delete(coachNotes).go();
        await delete(wearableEvents).go();
        await delete(drillPrescriptions).go();
        await delete(injuryAlerts).go();
        await delete(batKinematicsTable).go();
        await delete(poseTelemetryTable).go();
        await delete(deliveries).go();
        await delete(skillAttempts).go();
        await delete(aiCoachMessages).go();
        await delete(academyCredits).go();
        await delete(academies).go();
        await delete(sessions).go();
        await delete(users).go();
      });
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'cricket_ai_pro.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
