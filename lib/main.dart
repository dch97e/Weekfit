import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'data/mock/mock_auth_repository.dart';
import 'data/mock/mock_plan_repository.dart';
import 'data/mock/mock_session_repository.dart';
import 'domain/repositories/auth_repository.dart';
import 'domain/repositories/plan_repository.dart';
import 'domain/repositories/session_repository.dart';
import 'presentation/providers/auth_provider.dart';
import 'presentation/providers/locale_provider.dart';
import 'presentation/providers/plan_provider.dart';
import 'presentation/providers/session_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Repository instances — swap these for real implementations later
  final AuthRepository authRepo = MockAuthRepository();
  final PlanRepository planRepo = MockPlanRepository();
  final SessionRepository sessionRepo = MockSessionRepository();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LocaleProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider(authRepo)),
        ChangeNotifierProvider(create: (_) => PlanProvider(planRepo)),
        ChangeNotifierProvider(create: (_) => SessionProvider(sessionRepo)),
      ],
      child: const WeekFitApp(),
    ),
  );
}
