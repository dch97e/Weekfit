import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:fitai/l10n/generated/app_localizations.dart';
import 'package:fitai/core/theme/app_theme.dart';
import 'package:fitai/data/mock/mock_auth_repository.dart';
import 'package:fitai/data/mock/mock_session_repository.dart';
import 'package:fitai/data/mock_data.dart';
import 'package:fitai/domain/models/weekly_plan.dart';
import 'package:fitai/domain/repositories/plan_repository.dart';
import 'package:fitai/presentation/providers/auth_provider.dart';
import 'package:fitai/presentation/providers/locale_provider.dart';
import 'package:fitai/presentation/providers/plan_provider.dart';
import 'package:fitai/presentation/providers/session_provider.dart';
import 'package:fitai/presentation/screens/home/home_screen.dart';
import 'package:fitai/domain/models/profile.dart';

/// A plan repository that returns a plan immediately (no delay).
class _InstantPlanRepository implements PlanRepository {
  @override
  Future<WeeklyPlan> generatePlan(Profile profile) async {
    return MockData.samplePlan;
  }

  @override
  Future<WeeklyPlan?> getCurrentPlan() async {
    return MockData.samplePlan;
  }
}

Widget _homeApp({Locale locale = const Locale('es')}) {
  final planProvider = PlanProvider(_InstantPlanRepository());

  return MultiProvider(
    providers: [
      ChangeNotifierProvider<LocaleProvider>(
        create: (_) => LocaleProvider()..setLocale(locale),
      ),
      ChangeNotifierProvider<AuthProvider>(
        create: (_) => AuthProvider(MockAuthRepository()),
      ),
      ChangeNotifierProvider<PlanProvider>(
        create: (_) {
          planProvider.loadCurrentPlan();
          return planProvider;
        },
      ),
      ChangeNotifierProvider<SessionProvider>(
        create: (_) => SessionProvider(MockSessionRepository()),
      ),
    ],
    child: MaterialApp(
      theme: AppTheme.light,
      locale: locale,
      supportedLocales: S.supportedLocales,
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: const HomeScreen(),
    ),
  );
}

void main() {
  group('Home tab navigation', () {
    testWidgets('starts on Plan tab', (tester) async {
      await tester.pumpWidget(_homeApp());
      await tester.pumpAndSettle();

      // Plan tab content visible
      expect(find.text('Tu semana'), findsOneWidget);
      expect(find.text('Sesiones'), findsOneWidget);
    });

    testWidgets('switches to Today tab', (tester) async {
      await tester.pumpWidget(_homeApp());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Hoy'));
      await tester.pumpAndSettle();

      expect(find.text('Tu sesión de hoy'), findsOneWidget);
    });

    testWidgets('switches to Progress tab', (tester) async {
      await tester.pumpWidget(_homeApp());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Progreso'));
      await tester.pumpAndSettle();

      expect(find.text('Resumen semanal'), findsOneWidget);
      expect(find.text('3 sesiones completadas'), findsOneWidget);
    });

    testWidgets('switches to Profile tab', (tester) async {
      await tester.pumpWidget(_homeApp());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Tú'));
      await tester.pumpAndSettle();

      expect(find.text('Perfil'), findsWidgets);
      expect(find.text('Idioma'), findsOneWidget);
    });

    testWidgets('can switch back to Plan from another tab', (tester) async {
      await tester.pumpWidget(_homeApp());
      await tester.pumpAndSettle();

      // Go to Progress
      await tester.tap(find.text('Progreso'));
      await tester.pumpAndSettle();
      expect(find.text('Resumen semanal'), findsOneWidget);

      // Back to Plan
      await tester.tap(find.text('Plan'));
      await tester.pumpAndSettle();
      expect(find.text('Sesiones'), findsOneWidget);
    });

    testWidgets('tabs work in English', (tester) async {
      await tester.pumpWidget(_homeApp(locale: const Locale('en')));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Today'));
      await tester.pumpAndSettle();
      expect(find.text("Today's session"), findsOneWidget);

      await tester.tap(find.text('Progress'));
      await tester.pumpAndSettle();
      expect(find.text('Weekly summary'), findsOneWidget);

      await tester.tap(find.text('You'));
      await tester.pumpAndSettle();
      expect(find.text('Language'), findsOneWidget);
    });
  });
}
