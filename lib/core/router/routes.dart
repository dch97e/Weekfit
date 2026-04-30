import 'package:fitai/features/auth/presentation/login_screen.dart';
import 'package:fitai/features/auth/presentation/register_screen.dart';
import 'package:fitai/features/auth/presentation/welcome_screen.dart';
import 'package:fitai/features/onboarding/presentation/onboarding_screen.dart';
import 'package:fitai/features/plan/presentation/active_session_screen.dart';
import 'package:fitai/features/plan/presentation/feedback_screen.dart';
import 'package:fitai/features/plan/presentation/generating_screen.dart';
import 'package:fitai/features/plan/presentation/home_screen.dart';
import 'package:fitai/features/plan/presentation/session_detail_screen.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

part 'routes.g.dart';

@TypedGoRoute<WelcomeRoute>(path: '/')
class WelcomeRoute extends GoRouteData {
  const WelcomeRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const WelcomeScreen();
}

@TypedGoRoute<RegisterRoute>(path: '/register')
class RegisterRoute extends GoRouteData {
  const RegisterRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const RegisterScreen();
}

@TypedGoRoute<LoginRoute>(path: '/login')
class LoginRoute extends GoRouteData {
  const LoginRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const LoginScreen();
}

@TypedGoRoute<OnboardingRoute>(path: '/onboarding')
class OnboardingRoute extends GoRouteData {
  const OnboardingRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const OnboardingScreen();
}

@TypedGoRoute<GeneratingRoute>(path: '/generating')
class GeneratingRoute extends GoRouteData {
  const GeneratingRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const GeneratingScreen();
}

@TypedGoRoute<HomeRoute>(path: '/home')
class HomeRoute extends GoRouteData {
  const HomeRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const HomeScreen();
}

@TypedGoRoute<SessionDetailRoute>(
  path: '/session/:sessionId',
  routes: [
    TypedGoRoute<ActiveSessionRoute>(path: 'active'),
    TypedGoRoute<FeedbackRoute>(path: 'feedback'),
  ],
)
class SessionDetailRoute extends GoRouteData {
  const SessionDetailRoute({required this.sessionId});

  final String sessionId;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      SessionDetailScreen(sessionId: sessionId);
}

class ActiveSessionRoute extends GoRouteData {
  const ActiveSessionRoute({required this.sessionId});

  final String sessionId;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      ActiveSessionScreen(sessionId: sessionId);
}

class FeedbackRoute extends GoRouteData {
  const FeedbackRoute({required this.sessionId});

  final String sessionId;

  @override
  Widget build(BuildContext context, GoRouterState state) => FeedbackScreen(sessionId: sessionId);
}
