import 'package:fitai/features/auth/presentation/login_screen.dart';
import 'package:fitai/features/auth/presentation/register_screen.dart';
import 'package:fitai/features/auth/presentation/welcome_screen.dart';
import 'package:flutter_test/flutter_test.dart';

import '_harness.dart';

void main() {
  setUpAll(disableGoogleFontsRuntimeFetching);

  testWidgets('WelcomeScreen meets accessibility guidelines',
      (tester) async {
    await runIgnoringGoogleFontsErrors(() async {
      await tester.pumpWidget(accessibilityHarness(const WelcomeScreen()));
      await tester.pumpAndSettle();
      await expectAccessibilityGuidelines(tester);
    });
  });

  testWidgets('RegisterScreen meets accessibility guidelines',
      (tester) async {
    await runIgnoringGoogleFontsErrors(() async {
      await tester.pumpWidget(accessibilityHarness(const RegisterScreen()));
      await tester.pumpAndSettle();
      await expectAccessibilityGuidelines(tester);
    });
  });

  testWidgets('LoginScreen meets accessibility guidelines',
      (tester) async {
    await runIgnoringGoogleFontsErrors(() async {
      await tester.pumpWidget(accessibilityHarness(const LoginScreen()));
      await tester.pumpAndSettle();
      await expectAccessibilityGuidelines(tester);
    });
  });
}
