import 'package:fitai/features/plan/data/mock/mock_plan_data.dart';
import 'package:fitai/features/plan/presentation/active_session_screen.dart';
import 'package:fitai/features/plan/presentation/feedback_screen.dart';
import 'package:fitai/features/plan/presentation/home_screen.dart';
import 'package:fitai/features/plan/presentation/session_detail_screen.dart';
import 'package:flutter_test/flutter_test.dart';

import '_harness.dart';

void main() {
  setUpAll(disableGoogleFontsRuntimeFetching);

  // Use a 'pendiente' session so the active flow renders interactive rows.
  final pendingSession = MockPlanData.activePlan.sessions
      .firstWhere((s) => s.id == 'session-2');

  testWidgets('HomeScreen meets accessibility guidelines', (tester) async {
    await runIgnoringGoogleFontsErrors(() async {
      await tester.pumpWidget(accessibilityHarness(const HomeScreen()));
      await tester.pumpAndSettle();
      await expectAccessibilityGuidelines(tester);
    });
  });

  testWidgets('SessionDetailScreen meets accessibility guidelines',
      (tester) async {
    await runIgnoringGoogleFontsErrors(() async {
      await tester.pumpWidget(
        accessibilityHarness(SessionDetailScreen(sessionId: pendingSession.id)),
      );
      await tester.pumpAndSettle();
      await expectAccessibilityGuidelines(tester);
    });
  });

  testWidgets('ActiveSessionScreen meets accessibility guidelines',
      (tester) async {
    await runIgnoringGoogleFontsErrors(() async {
      await tester.pumpWidget(
        accessibilityHarness(ActiveSessionScreen(sessionId: pendingSession.id)),
      );
      await tester.pumpAndSettle();
      await expectAccessibilityGuidelines(tester);
    });
  });

  testWidgets('FeedbackScreen meets accessibility guidelines',
      (tester) async {
    await runIgnoringGoogleFontsErrors(() async {
      await tester.pumpWidget(
        accessibilityHarness(FeedbackScreen(sessionId: pendingSession.id)),
      );
      await tester.pumpAndSettle();
      await expectAccessibilityGuidelines(tester);
    });
  });
}
