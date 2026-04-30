import 'package:fitai/features/plan/presentation/generating_screen.dart';
import 'package:flutter_test/flutter_test.dart';

import '_harness.dart';

void main() {
  setUpAll(disableGoogleFontsRuntimeFetching);

  testWidgets('GeneratingScreen meets accessibility guidelines',
      (tester) async {
    await runIgnoringGoogleFontsErrors(() async {
      // Don't pumpAndSettle: the spinner animates indefinitely and the timer
      // would navigate after 5s. One frame is enough for the static layout.
      await tester.pumpWidget(accessibilityHarness(const GeneratingScreen()));
      await tester.pump();
      await expectAccessibilityGuidelines(tester);
    });
  });
}
