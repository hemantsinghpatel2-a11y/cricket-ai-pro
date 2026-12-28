import 'package:cricket_ai_pro/core/database/app_database.dart';
import 'package:cricket_ai_pro/core/database/demo_data.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Drift AppDatabase seeds all 13 tables, reads DAOs, and wipes cleanly', () async {
    final db = AppDatabase.inMemory();
    addTearDown(db.close);

    await DemoDataSeeder.seedIfEmpty(db);

    final user = await db.getUserById(DemoDataSeeder.defaultUserId);
    expect(user, isNotNull);
    expect(user!.name, 'Rohan Kulkarni');

    final sessions = await db.getSessionsForUser(user.id);
    expect(sessions, hasLength(1));

    final deliveries = await db.getDeliveriesForSession(sessions.first.id);
    expect(deliveries.length, 12);

    final pose = await db.getPoseForDelivery(deliveries.first.id);
    expect(pose, isNotNull);

    final bat = await db.getBatKinematicsForDelivery(deliveries.first.id);
    expect(bat, isNotNull);

    final alerts = await db.getAlertsForUser(user.id);
    expect(alerts, isNotEmpty);
    await db.acknowledgeAlert(alerts.first.id);

    final drills = await db.getDrillsForUser(user.id);
    expect(drills, isNotEmpty);
    await db.toggleDrillCompleted(drills.first.id, true);

    final wearableEvents = await db.getWearableEvents(sessions.first.id);
    expect(wearableEvents.length, 6);

    final attempts = await db.getSkillAttempts(user.id);
    expect(attempts.length, 2);

    final messages = await db.getCoachMessages(user.id);
    expect(messages, isNotEmpty);

    final academies = await db.getAcademies();
    expect(academies, hasLength(1));
    final credits = await db.getCreditsForAcademy(academies.first.id);
    expect(credits!.clipsQuota, 10000);

    await db.wipeAllData();
    expect(await db.getAllUsers(), isEmpty);
    expect(await db.getRecentDeliveries(), isEmpty);
  });
}
