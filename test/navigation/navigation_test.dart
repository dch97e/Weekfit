import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:fitai/l10n/generated/app_localizations.dart';
import 'package:fitai/core/theme/app_theme.dart';
import 'package:fitai/data/mock/mock_auth_repository.dart';
import 'package:fitai/data/mock/mock_plan_repository.dart';
import 'package:fitai/data/mock/mock_session_repository.dart';
import 'package:fitai/presentation/providers/auth_provider.dart';
import 'package:fitai/presentation/providers/locale_provider.dart';
import 'package:fitai/presentation/providers/plan_provider.dart';
import 'package:fitai/presentation/providers/session_provider.dart';
import 'package:fitai/presentation/navigation/app_router.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

Widget _routerApp({String initialLocation = '/welcome'}) {
  final router = AppRouter.create(initialLocation: initialLocation);
  return MultiProvider(
    providers: [
      ChangeNotifierProvider<LocaleProvider>(
        create: (_) => LocaleProvider()..setLocale(const Locale('es')),
      ),
      ChangeNotifierProvider<AuthProvider>(
        create: (_) => AuthProvider(MockAuthRepository()),
      ),
      ChangeNotifierProvider<PlanProvider>(
        create: (_) => PlanProvider(MockPlanRepository()),
      ),
      ChangeNotifierProvider<SessionProvider>(
        create: (_) => SessionProvider(MockSessionRepository()),
      ),
    ],
    child: MaterialApp.router(
      theme: AppTheme.light,
      locale: const Locale('es'),
      supportedLocales: S.supportedLocales,
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: router,
    ),
  );
}

void main() {
  group('Navigation', () {
    testWidgets('starts at welcome screen', (tester) async {
      await tester.pumpWidget(_routerApp());
      await tester.pumpAndSettle();

      expect(find.text('Tu semana empieza aquí'), findsOneWidget);
    });

    testWidgets('welcome -> register', (tester) async {
      await tester.pumpWidget(_routerApp());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Empezar'));
      await tester.pumpAndSettle();

      expect(find.text('Crear cuenta'), findsOneWidget);
    });

    testWidgets('welcome -> login', (tester) async {
      await tester.pumpWidget(_routerApp());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Ya tengo cuenta'));
      await tester.pumpAndSettle();

      expect(find.text('Iniciar sesión'), findsOneWidget);
    });

    testWidgets('login -> register link', (tester) async {
      await tester.pumpWidget(_routerApp(initialLocation: '/login'));
      await tester.pumpAndSettle();

      final link = find.text('Regístrate');
      await tester.ensureVisible(link);
      await tester.pumpAndSettle();
      await tester.tap(link);
      await tester.pumpAndSettle();

      expect(find.text('Crear cuenta'), findsOneWidget);
    });

    testWidgets('register -> login link', (tester) async {
      await tester.pumpWidget(_routerApp(initialLocation: '/register'));
      await tester.pumpAndSettle();

      final link = find.text('Inicia sesión');
      await tester.ensureVisible(link);
      await tester.pumpAndSettle();
      await tester.tap(link);
      await tester.pumpAndSettle();

      expect(find.text('Iniciar sesión'), findsOneWidget);
    });
  });
}
