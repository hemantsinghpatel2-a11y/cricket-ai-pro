import 'package:cricket_ai_pro/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('CricketAI Pro boots cleanly and navigates primary hubs', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: CricketAiProApp(seedDatabase: false),
      ),
    );
    await tester.pumpAndSettle();

    // Home Command Dashboard renders
    expect(find.text('Command Center'), findsOneWidget);
    expect(find.text('Quick Start'), findsOneWidget);

    // Switch to Analytics Hub tab
    await tester.tap(find.text('Analytics'));
    await tester.pumpAndSettle();
    expect(find.text('Session Analytics Hub'), findsOneWidget);

    // Switch to Skills / Passport tab
    await tester.tap(find.text('Skills'));
    await tester.pumpAndSettle();
    expect(find.text('Skills, Passport & Rivalry'), findsOneWidget);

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
