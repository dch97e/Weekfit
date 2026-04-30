import 'package:fitai/features/auth/presentation/welcome_screen.dart';
import 'package:fitai/features/plan/data/mock/mock_plan_data.dart';
import 'package:fitai/features/plan/presentation/active_session_screen.dart';
import 'package:fitai/features/plan/presentation/feedback_screen.dart';
import 'package:fitai/features/plan/presentation/home_screen.dart';
import 'package:fitai/features/plan/presentation/session_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '_harness.dart';

void main() {
  setUpAll(disableGoogleFontsRuntimeFetching);

  final pendingSession = MockPlanData.activePlan.sessions
      .firstWhere((s) => s.id == 'session-2');

  testWidgets('WelcomeScreen meets accessibility guidelines (dark)',
      (tester) async {
    await runIgnoringGoogleFontsErrors(() async {
      await tester.pumpWidget(
        accessibilityHarness(
          const WelcomeScreen(),
          brightness: Brightness.dark,
        ),
      );
      await tester.pumpAndSettle();
      await expectAccessibilityGuidelines(tester);
    });
  });

  testWidgets('HomeScreen meets accessibility guidelines (dark)',
      (tester) async {
    await runIgnoringGoogleFontsErrors(() async {
      await tester.pumpWidget(
        accessibilityHarness(
          const HomeScreen(),
          brightness: Brightness.dark,
        ),
      );
      await tester.pumpAndSettle();
      await expectAccessibilityGuidelines(tester);
    });
  });

  testWidgets('SessionDetailScreen meets accessibility guidelines (dark)',
      (tester) async {
    await runIgnoringGoogleFontsErrors(() async {
      await tester.pumpWidget(
        accessibilityHarness(
          SessionDetailScreen(sessionId: pendingSession.id),
          brightness: Brightness.dark,
        ),
      );
      await tester.pumpAndSettle();
      await expectAccessibilityGuidelines(tester);
    });
  });

  testWidgets('ActiveSessionScreen meets accessibility guidelines (dark)',
      (tester) async {
    await runIgnoringGoogleFontsErrors(() async {
      await tester.pumpWidget(
        accessibilityHarness(
          ActiveSessionScreen(sessionId: pendingSession.id),
          brightness: Brightness.dark,
        ),
      );
      await tester.pumpAndSettle();
      await expectAccessibilityGuidelines(tester);
    });
  });

  testWidgets('FeedbackScreen meets accessibility guidelines (dark)',
      (tester) async {
    await runIgnoringGoogleFontsErrors(() async {
      await tester.pumpWidget(
        accessibilityHarness(
          FeedbackScreen(sessionId: pendingSession.id),
          brightness: Brightness.dark,
        ),
      );
      await tester.pumpAndSettle();
      await expectAccessibilityGuidelines(tester);
    });
  });
}
