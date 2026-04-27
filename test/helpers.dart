import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:fitai/l10n/generated/app_localizations.dart';
import 'package:fitai/core/theme/app_theme.dart';
import 'package:provider/provider.dart';
import 'package:fitai/data/mock/mock_auth_repository.dart';
import 'package:fitai/data/mock/mock_plan_repository.dart';
import 'package:fitai/data/mock/mock_session_repository.dart';
import 'package:fitai/presentation/providers/auth_provider.dart';
import 'package:fitai/presentation/providers/locale_provider.dart';
import 'package:fitai/presentation/providers/plan_provider.dart';
import 'package:fitai/presentation/providers/session_provider.dart';

/// Wraps a widget with MaterialApp, localization, theme, and all providers.
Widget testApp(
  Widget child, {
  Locale locale = const Locale('es'),
  AuthProvider? authProvider,
  PlanProvider? planProvider,
  SessionProvider? sessionProvider,
}) {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider<LocaleProvider>(
        create: (_) => LocaleProvider()..setLocale(locale),
      ),
      ChangeNotifierProvider<AuthProvider>(
        create: (_) => authProvider ?? AuthProvider(MockAuthRepository()),
      ),
      ChangeNotifierProvider<PlanProvider>(
        create: (_) => planProvider ?? PlanProvider(MockPlanRepository()),
      ),
      ChangeNotifierProvider<SessionProvider>(
        create: (_) =>
            sessionProvider ?? SessionProvider(MockSessionRepository()),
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
      home: child,
    ),
  );
}
