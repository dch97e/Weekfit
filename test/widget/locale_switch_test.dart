import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fitai/presentation/screens/welcome/welcome_screen.dart';

import '../helpers.dart';

void main() {
  group('Language switching', () {
    testWidgets('welcome screen renders in Spanish by default', (tester) async {
      await tester.pumpWidget(testApp(const WelcomeScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Tu semana empieza aquí'), findsOneWidget);
      expect(find.text('Empezar'), findsOneWidget);
    });

    testWidgets('welcome screen renders in English', (tester) async {
      await tester.pumpWidget(
        testApp(const WelcomeScreen(), locale: const Locale('en')),
      );
      await tester.pumpAndSettle();

      expect(find.text('Your week starts here'), findsOneWidget);
      expect(find.text('Get started'), findsOneWidget);
    });
  });
}
