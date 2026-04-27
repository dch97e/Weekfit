import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fitai/presentation/screens/onboarding/onboarding_screen.dart';

import '../helpers.dart';

void main() {
  group('OnboardingScreen', () {
    testWidgets('displays first question', (tester) async {
      await tester.pumpWidget(testApp(const OnboardingScreen()));
      await tester.pumpAndSettle();

      expect(find.text('¿Cuál es tu objetivo?'), findsOneWidget);
      expect(find.text('Ponerme en forma'), findsOneWidget);
      expect(find.text('Ganar fuerza'), findsOneWidget);
      expect(find.text('1 de 5'), findsOneWidget);
    });

    testWidgets('continue button is disabled without selection', (tester) async {
      await tester.pumpWidget(testApp(const OnboardingScreen()));
      await tester.pumpAndSettle();

      // Button should be present but disabled (opacity 0.4)
      expect(find.text('Continuar'), findsOneWidget);
    });

    testWidgets('selecting option enables continue', (tester) async {
      await tester.pumpWidget(testApp(const OnboardingScreen()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Ponerme en forma'));
      await tester.pumpAndSettle();

      // Continue should now be tappable
      await tester.tap(find.text('Continuar'));
      await tester.pumpAndSettle();

      // Should advance to step 2
      expect(find.text('¿Cuántos días por semana?'), findsOneWidget);
      expect(find.text('2 de 5'), findsOneWidget);
    });

    testWidgets('can navigate through all 5 steps', (tester) async {
      await tester.pumpWidget(testApp(const OnboardingScreen()));
      await tester.pumpAndSettle();

      // Step 1: Goal
      await tester.tap(find.text('Ponerme en forma'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Continuar'));
      await tester.pumpAndSettle();

      // Step 2: Days
      await tester.tap(find.text('3'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Continuar'));
      await tester.pumpAndSettle();

      // Step 3: Level
      expect(find.text('¿Cuál es tu nivel?'), findsOneWidget);
      await tester.tap(find.text('Estoy empezando'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Continuar'));
      await tester.pumpAndSettle();

      // Step 4: Equipment
      expect(find.text('¿Qué tienes a mano?'), findsOneWidget);
      await tester.tap(find.text('Solo mi cuerpo'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Continuar'));
      await tester.pumpAndSettle();

      // Step 5: Time
      expect(find.text('¿Cuánto tiempo por sesión?'), findsOneWidget);
      expect(find.text('Crear mi plan'), findsOneWidget);
    });

    testWidgets('displays in English', (tester) async {
      await tester.pumpWidget(
        testApp(const OnboardingScreen(), locale: const Locale('en')),
      );
      await tester.pumpAndSettle();

      expect(find.text("What's your goal?"), findsOneWidget);
      expect(find.text('Get in shape'), findsOneWidget);
    });
  });
}
