import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:fitai/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Complete user flow', () {
    testWidgets('welcome -> register -> onboarding -> loading -> home',
        (tester) async {
      app.main();
      await tester.pumpAndSettle();

      // Welcome screen
      expect(find.text('Tu semana empieza aquí'), findsOneWidget);

      // Navigate to register
      await tester.tap(find.text('Empezar'));
      await tester.pumpAndSettle();

      // Fill registration form
      expect(find.text('Crear cuenta'), findsOneWidget);
      await tester.enterText(find.byType(TextFormField).at(0), 'Ana');
      await tester.enterText(find.byType(TextFormField).at(1), 'ana@test.com');
      await tester.enterText(find.byType(TextFormField).at(2), '123456');
      await tester.tap(find.text('Registrarme'));
      await tester.pumpAndSettle();

      // Onboarding step 1: Goal
      expect(find.text('¿Cuál es tu objetivo?'), findsOneWidget);
      await tester.tap(find.text('Ponerme en forma'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Continuar'));
      await tester.pumpAndSettle();

      // Step 2: Days
      expect(find.text('¿Cuántos días por semana?'), findsOneWidget);
      await tester.tap(find.text('4'));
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
      await tester.tap(find.text('30 min'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Crear mi plan'));
      await tester.pumpAndSettle();

      // Loading screen
      expect(find.text('Preparando tu semana…'), findsOneWidget);

      // Wait for plan generation and transition
      await tester.pumpAndSettle(const Duration(seconds: 10));

      // Home screen
      expect(find.text('Tu semana'), findsOneWidget);
    });
  });

  group('Language switching integration', () {
    testWidgets('app starts with device locale', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      // Default locale should show Spanish content
      expect(find.text('Tu semana empieza aquí'), findsOneWidget);
    });
  });
}
