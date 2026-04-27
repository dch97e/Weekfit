import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fitai/core/widgets/app_logo.dart';
import 'package:fitai/presentation/screens/auth/login_screen.dart';

import '../helpers.dart';

void main() {
  group('LoginScreen', () {
    testWidgets('displays login form fields', (tester) async {
      await tester.pumpWidget(testApp(const LoginScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Iniciar sesión'), findsOneWidget);
      expect(find.text('Email'), findsOneWidget);
      expect(find.text('Contraseña'), findsOneWidget);
      expect(find.text('Entrar'), findsOneWidget);
    });

    testWidgets('shows validation errors on empty submit', (tester) async {
      await tester.pumpWidget(testApp(const LoginScreen()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Entrar'));
      await tester.pumpAndSettle();

      expect(find.text('Campo obligatorio'), findsWidgets);
    });

    testWidgets('displays logo above form', (tester) async {
      await tester.pumpWidget(testApp(const LoginScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(AppLogo), findsOneWidget);
      expect(find.bySemanticsLabel('WeekFit logo'), findsOneWidget);
    });

    testWidgets('displays in English', (tester) async {
      await tester.pumpWidget(
        testApp(const LoginScreen(), locale: const Locale('en')),
      );
      await tester.pumpAndSettle();

      expect(find.text('Log in'), findsWidgets);
      expect(find.text('Email'), findsOneWidget);
      expect(find.text('Password'), findsOneWidget);
    });
  });
}
