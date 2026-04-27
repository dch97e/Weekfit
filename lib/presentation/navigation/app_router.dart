import 'package:go_router/go_router.dart';

import '../screens/welcome/welcome_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/onboarding/onboarding_screen.dart';
import '../screens/loading/loading_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/session/session_detail_screen.dart';
import '../screens/session/session_in_progress_screen.dart';
import '../screens/feedback/feedback_screen.dart';

class AppRouter {
  static final _routes = <RouteBase>[
    GoRoute(
      path: '/welcome',
      name: 'welcome',
      builder: (context, state) => const WelcomeScreen(),
    ),
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/register',
      name: 'register',
      builder: (context, state) => const RegisterScreen(),
    ),
    GoRoute(
      path: '/onboarding',
      name: 'onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(
      path: '/loading',
      name: 'loading',
      builder: (context, state) => const LoadingScreen(),
    ),
    GoRoute(
      path: '/home',
      name: 'home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/session/:id',
      name: 'sessionDetail',
      builder: (context, state) => SessionDetailScreen(
        sessionId: state.pathParameters['id']!,
      ),
    ),
    GoRoute(
      path: '/session/:id/progress',
      name: 'sessionProgress',
      builder: (context, state) => SessionInProgressScreen(
        sessionId: state.pathParameters['id']!,
      ),
    ),
    GoRoute(
      path: '/session/:id/feedback',
      name: 'feedback',
      builder: (context, state) => FeedbackScreen(
        sessionId: state.pathParameters['id']!,
      ),
    ),
  ];

  /// Creates a fresh GoRouter instance. Use this instead of a static final
  /// so tests get isolated router state.
  static GoRouter create({String initialLocation = '/welcome'}) {
    return GoRouter(
      initialLocation: initialLocation,
      routes: _routes,
    );
  }
}
