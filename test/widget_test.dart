import 'package:cricket_ai_pro/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('CricketAI Pro boots cleanly with empty production state (no demo data)', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: CricketAiProApp(),
      ),
    );
    await tester.pumpAndSettle();

    // Home Command Dashboard renders real actions & empty count
    expect(find.text('Command Center'), findsOneWidget);
    expect(find.text('Open Camera'), findsOneWidget);
    expect(find.text('Import Video'), findsOneWidget);
    expect(find.text('0 Clips'), findsOneWidget);

    // Switch to Analytics Hub -> clean empty state (no fake data)
    await tester.tap(find.text('Analytics'));
    await tester.pumpAndSettle();
    expect(
      find.text('No recordings yet — Open Camera to start a session'),
      findsOneWidget,
    );

    // Switch to Skills / Passport -> zero fake streaks or fake leaderboard entries
    await tester.tap(find.text('Skills'));
    await tester.pumpAndSettle();
    expect(find.text('Skills, Passport & Rivalry'), findsOneWidget);
    expect(find.text('Arjun Mehta'), findsNothing);

    // Switch to AI Coach tab
    await tester.tap(find.text('AI Coach'));
    await tester.pumpAndSettle();
    expect(find.text('Build a 7-day plan'), findsOneWidget);
  });

  testWidgets('SafeStartupErrorApp displays readable error & stack trace', (tester) async {
    await tester.pumpWidget(
      const SafeStartupErrorApp(
        error: 'SampleStartupException: test failure',
        stackTrace: '#0 main (package:cricket_ai_pro/main.dart:12)',
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('CricketAI Pro — Safe Mode'), findsOneWidget);
    expect(find.text('Copy Error Log'), findsOneWidget);
    expect(find.text('Retry Launch'), findsOneWidget);
  });
}
