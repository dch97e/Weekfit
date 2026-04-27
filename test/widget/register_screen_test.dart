import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fitai/core/widgets/app_logo.dart';
import 'package:fitai/presentation/screens/auth/register_screen.dart';

import '../helpers.dart';

void main() {
  group('RegisterScreen', () {
    testWidgets('displays form fields', (tester) async {
      await tester.pumpWidget(testApp(const RegisterScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Crear cuenta'), findsOneWidget);
      expect(find.text('Nombre'), findsOneWidget);
      expect(find.text('Email'), findsOneWidget);
      expect(find.text('Contraseña'), findsOneWidget);
    });

    testWidgets('displays logo above form', (tester) async {
      await tester.pumpWidget(testApp(const RegisterScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(AppLogo), findsOneWidget);
      expect(find.bySemanticsLabel('WeekFit logo'), findsOneWidget);
    });

    testWidgets('shows validation errors on empty submit', (tester) async {
      await tester.pumpWidget(testApp(const RegisterScreen()));
      await tester.pumpAndSettle();

      final btn = find.text('Registrarme');
      await tester.ensureVisible(btn);
      await tester.pumpAndSettle();
      await tester.tap(btn);
      await tester.pumpAndSettle();

      expect(find.text('Campo obligatorio'), findsWidgets);
    });

    testWidgets('shows email validation error', (tester) async {
      await tester.pumpWidget(testApp(const RegisterScreen()));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextFormField).at(0), 'Ana');
      await tester.enterText(find.byType(TextFormField).at(1), 'invalid');
      await tester.enterText(find.byType(TextFormField).at(2), '123456');

      final btn = find.text('Registrarme');
      await tester.ensureVisible(btn);
      await tester.pumpAndSettle();
      await tester.tap(btn);
      await tester.pumpAndSettle();

      expect(find.text('Email no válido'), findsOneWidget);
    });

    testWidgets('shows password length validation', (tester) async {
      await tester.pumpWidget(testApp(const RegisterScreen()));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextFormField).at(0), 'Ana');
      await tester.enterText(find.byType(TextFormField).at(1), 'a@b.com');
      await tester.enterText(find.byType(TextFormField).at(2), '123');

      final btn = find.text('Registrarme');
      await tester.ensureVisible(btn);
      await tester.pumpAndSettle();
      await tester.tap(btn);
      await tester.pumpAndSettle();

      expect(find.text('Mínimo 6 caracteres'), findsOneWidget);
    });
  });
}
