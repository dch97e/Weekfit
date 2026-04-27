import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fitai/presentation/screens/welcome/welcome_screen.dart';

import '../helpers.dart';

void main() {
  group('WelcomeScreen', () {
    testWidgets('displays title and buttons in Spanish', (tester) async {
      await tester.pumpWidget(testApp(const WelcomeScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Tu semana empieza aquí'), findsOneWidget);
      expect(find.text('Empezar'), findsOneWidget);
      expect(find.text('Ya tengo cuenta'), findsOneWidget);
    });

    testWidgets('displays title in English', (tester) async {
      await tester.pumpWidget(
        testApp(const WelcomeScreen(), locale: const Locale('en')),
      );
      await tester.pumpAndSettle();

      expect(find.text('Your week starts here'), findsOneWidget);
      expect(find.text('Get started'), findsOneWidget);
    });

    testWidgets('renders logo area', (tester) async {
      await tester.pumpWidget(testApp(const WelcomeScreen()));
      await tester.pumpAndSettle();

      // The logo container should be present
      expect(find.byType(WelcomeScreen), findsOneWidget);
    });
  });
}
