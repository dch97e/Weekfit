import 'package:fitai/core/router/routes.dart';
import 'package:fitai/features/auth/presentation/providers/auth_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'router.g.dart';

@Riverpod(keepAlive: true)
GoRouter router(RouterRef ref) {
  final refresh = _RouterRefresh(ref);
  ref.onDispose(refresh.dispose);

  return GoRouter(
    initialLocation: const WelcomeRoute().location,
    refreshListenable: refresh,
    redirect: (context, state) {
      final isLoggedIn = ref.read(currentUserProvider).valueOrNull != null;
      final loc = state.matchedLocation;
      final isOnAuth = loc == const WelcomeRoute().location ||
          loc == const LoginRoute().location ||
          loc == const RegisterRoute().location;

      if (!isLoggedIn && !isOnAuth) return const WelcomeRoute().location;
      if (isLoggedIn && isOnAuth) return const HomeRoute().location;
      return null;
    },
    routes: $appRoutes,
  );
}

class _RouterRefresh extends ChangeNotifier {
  _RouterRefresh(Ref ref) {
    ref.listen<Object?>(currentUserProvider, (_, __) => notifyListeners());
  }
}
