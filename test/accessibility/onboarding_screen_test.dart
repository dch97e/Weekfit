import 'package:fitai/features/onboarding/presentation/onboarding_screen.dart';
import 'package:flutter_test/flutter_test.dart';

import '_harness.dart';

void main() {
  setUpAll(disableGoogleFontsRuntimeFetching);

  testWidgets('OnboardingScreen meets accessibility guidelines',
      (tester) async {
    await runIgnoringGoogleFontsErrors(() async {
      await tester.pumpWidget(accessibilityHarness(const OnboardingScreen()));
      await tester.pumpAndSettle();
      await expectAccessibilityGuidelines(tester);
    });
  });
}
