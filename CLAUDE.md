# WeekFit — Instrucciones para Claude Code

Eres el desarrollador principal de **WeekFit**, una app Flutter con arquitectura de producción. Esta fase es **solo frontend con mocks**, pero el código debe estar estructurado para conectar el backend real sin refactoring: interfaces limpias, separación de capas, estado predecible.

Lee este documento completo antes de tocar cualquier archivo.

---

## 1. Visión del producto

WeekFit genera planes de entrenamiento personalizados con IA. El usuario responde 5 preguntas en el onboarding y recibe una semana de entrenamientos. Al terminar cada sesión da feedback y el plan siguiente se ajusta.

**Flujo:** `Bienvenida → Registro → Onboarding (5 pasos) → Cargando plan → Mi Semana → Detalle sesión → Sesión en curso → Feedback → Mi Semana`

---

## 2. Stack y principios

### Dependencias

```yaml
dependencies:
  flutter:
    sdk: flutter

  # Estado
  flutter_riverpod: ^2.6.1
  riverpod_annotation: ^2.3.5
  hooks_riverpod: ^2.6.1
  flutter_hooks: ^0.20.5

  # Modelos inmutables
  freezed_annotation: ^2.4.4
  json_annotation: ^4.9.0

  # Navegación tipada
  go_router: ^14.x

  # UI
  google_fonts: ^6.x
  lucide_icons: ^1.x

  # Utilidades funcionales
  fpdart: ^1.1.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  build_runner: ^2.4.x
  riverpod_generator: ^2.4.x
  freezed: ^2.5.x
  json_serializable: ^6.8.x
  custom_lint: ^0.6.x
  riverpod_lint: ^2.3.x
  very_good_analysis: ^6.x
```

### Principios de arquitectura

1. **Clean Architecture** en 3 capas: `domain` → `data` → `presentation`. Las dependencias solo apuntan hacia dentro (domain no importa nada de Flutter).
2. **Feature-first**: cada feature es un módulo autónomo con sus 3 capas.
3. **Inversión de dependencias**: `domain` define interfaces (`abstract class`). `data` las implementa. Los providers inyectan la implementación correcta (mock ahora, real después).
4. **Immutabilidad**: todos los modelos con `@freezed`. Sin objetos mutables en el estado.
5. **Estado con codegen**: Riverpod con `@riverpod` / `@Riverpod`. Sin boilerplate manual.
6. **UI sin lógica**: los widgets leen providers y delegan acciones a notifiers. Nada de lógica de negocio en el árbol de widgets.
7. **Result type**: operaciones que pueden fallar devuelven `TaskEither<Failure, T>` de fpdart. Sin `try/catch` en la UI.
8. **Hooks para estado local**: `HookConsumerWidget` para estado efímero de widget (controladores, animaciones, focus). Sin `StatefulWidget` salvo excepciones justificadas.

---

## 3. Estructura de carpetas

```
lib/
├── main.dart
├── bootstrap.dart                  # inicialización, ProviderContainer de override
├── app.dart                        # MaterialApp.router + ProviderScope
│
├── core/
│   ├── theme/
│   │   ├── app_theme.dart
│   │   ├── app_colors.dart
│   │   └── app_text_styles.dart
│   ├── router/
│   │   ├── router.dart             # GoRouter con typed routes
│   │   └── routes.dart             # GoRouteData subclasses
│   ├── error/
│   │   └── failures.dart           # sealed class Failure
│   └── utils/
│       └── extensions.dart
│
├── features/
│   ├── auth/
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── auth_user.dart
│   │   │   └── repositories/
│   │   │       └── auth_repository.dart        # abstract interface
│   │   ├── data/
│   │   │   └── repositories/
│   │   │       └── mock_auth_repository.dart   # implementación mock
│   │   └── presentation/
│   │       ├── providers/
│   │       │   └── auth_provider.dart
│   │       ├── welcome_screen.dart
│   │       ├── register_screen.dart
│   │       └── login_screen.dart
│   │
│   ├── onboarding/
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── user_profile.dart
│   │   │   └── repositories/
│   │   │       └── profile_repository.dart
│   │   ├── data/
│   │   │   └── repositories/
│   │   │       └── mock_profile_repository.dart
│   │   └── presentation/
│   │       ├── providers/
│   │       │   └── onboarding_provider.dart
│   │       ├── onboarding_screen.dart
│   │       └── widgets/
│   │           ├── step_indicator.dart
│   │           └── onboarding_option.dart
│   │
│   └── plan/
│       ├── domain/
│       │   ├── entities/
│       │   │   ├── weekly_plan.dart
│       │   │   ├── session.dart
│       │   │   ├── exercise.dart
│       │   │   └── session_feedback.dart
│       │   ├── repositories/
│       │   │   └── plan_repository.dart
│       │   └── use_cases/
│       │       ├── get_active_plan.dart
│       │       ├── complete_session.dart
│       │       └── submit_feedback.dart
│       ├── data/
│       │   ├── mock/
│       │   │   └── mock_plan_data.dart         # datos hardcoded
│       │   └── repositories/
│       │       └── mock_plan_repository.dart
│       └── presentation/
│           ├── providers/
│           │   ├── plan_provider.dart
│           │   └── active_session_provider.dart
│           ├── generating_screen.dart
│           ├── home_screen.dart
│           ├── session_detail_screen.dart
│           ├── active_session_screen.dart
│           ├── feedback_screen.dart
│           └── widgets/
│               ├── session_card.dart
│               ├── exercise_row.dart
│               ├── weekly_progress_bar.dart
│               └── feedback_chip.dart
│
└── shared/
    └── widgets/
        ├── primary_button.dart
        ├── outlined_app_button.dart
        └── app_scaffold.dart
```

---

## 4. Capa de dominio

### Entidades con `@freezed`

```dart
// lib/features/plan/domain/entities/exercise.dart
import 'package:freezed_annotation/freezed_annotation.dart';
part 'exercise.freezed.dart';

@freezed
class Exercise with _$Exercise {
  const factory Exercise({
    required String id,
    required String sessionId,
    required String nombre,
    required int series,
    required int repeticiones,
    required int descansoSegundos,
    required int orden,
    @Default(false) bool completado,
  }) = _Exercise;
}

// lib/features/plan/domain/entities/session.dart
@freezed
class Session with _$Session {
  const factory Session({
    required String id,
    required String nombre,
    required int diaNumero,
    required String diaNombre,
    required int duracionEstimadaMin,
    @Default(SessionEstado.pendiente) SessionEstado estado,
    @Default([]) List<Exercise> exercises,
  }) = _Session;
}

enum SessionEstado { pendiente, completada }

// lib/features/plan/domain/entities/weekly_plan.dart
@freezed
class WeeklyPlan with _$WeeklyPlan {
  const WeeklyPlan._();
  const factory WeeklyPlan({
    required String id,
    required int semanaNumero,
    required DateTime fechaInicio,
    required DateTime fechaFin,
    @Default([]) List<Session> sessions,
  }) = _WeeklyPlan;

  int get completadas => sessions.where((s) => s.estado == SessionEstado.completada).length;
  int get total => sessions.length;
  double get progreso => total == 0 ? 0 : completadas / total;
}

// lib/features/plan/domain/entities/session_feedback.dart
@freezed
class SessionFeedback with _$SessionFeedback {
  const factory SessionFeedback({
    required String sessionId,
    required Valoracion valoracion,
    String? comentario,
  }) = _SessionFeedback;
}

enum Valoracion { muyFacil, justo, muyDificil }

// lib/features/onboarding/domain/entities/user_profile.dart
@freezed
class UserProfile with _$UserProfile {
  const factory UserProfile({
    required String userId,
    required Nivel nivel,
    required Objetivo objetivo,
    required int diasPorSemana,
    required int duracionSesion,
    required Equipamiento equipamiento,
    String? limitaciones,
  }) = _UserProfile;
}

enum Nivel { principiante, intermedio }
enum Objetivo { perderGrasa, ganarMusculo, mantenerse }
enum Equipamiento { sinEquipo, mancuernas, gimnasio }

// lib/features/auth/domain/entities/auth_user.dart
@freezed
class AuthUser with _$AuthUser {
  const factory AuthUser({
    required String id,
    required String email,
    required String nombre,
  }) = _AuthUser;
}
```

### Failures (sealed class)

```dart
// lib/core/error/failures.dart
sealed class Failure {
  const Failure(this.message);
  final String message;
}

class AuthFailure extends Failure {
  const AuthFailure(super.message);
}

class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

class PlanFailure extends Failure {
  const PlanFailure(super.message);
}

class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}
```

### Interfaces de repositorios

```dart
// lib/features/plan/domain/repositories/plan_repository.dart
import 'package:fpdart/fpdart.dart';
import '../entities/weekly_plan.dart';
import '../entities/session_feedback.dart';
import '../../../../core/error/failures.dart';

abstract interface class PlanRepository {
  TaskEither<PlanFailure, WeeklyPlan> getActivePlan(String userId);
  TaskEither<PlanFailure, Unit> completeSession(String sessionId);
  TaskEither<PlanFailure, Unit> submitFeedback(SessionFeedback feedback);
  TaskEither<PlanFailure, WeeklyPlan> generatePlan(String userId);
}

// lib/features/auth/domain/repositories/auth_repository.dart
abstract interface class AuthRepository {
  TaskEither<AuthFailure, AuthUser> signUp({required String email, required String password, required String nombre});
  TaskEither<AuthFailure, AuthUser> signIn({required String email, required String password});
  TaskEither<AuthFailure, Unit> signOut();
  Option<AuthUser> getCurrentUser();
}

// lib/features/onboarding/domain/repositories/profile_repository.dart
abstract interface class ProfileRepository {
  TaskEither<PlanFailure, Unit> saveProfile(UserProfile profile);
  TaskEither<PlanFailure, Option<UserProfile>> getProfile(String userId);
}
```

### Use Cases

```dart
// lib/features/plan/domain/use_cases/get_active_plan.dart
// Cada use case es una clase con un único método 'call'.
// Recibe repositorios por constructor (inyectados vía Riverpod).

class GetActivePlan {
  const GetActivePlan(this._repository);
  final PlanRepository _repository;

  TaskEither<PlanFailure, WeeklyPlan> call(String userId) =>
    _repository.getActivePlan(userId);
}

// lib/features/plan/domain/use_cases/complete_session.dart
class CompleteSession {
  const CompleteSession(this._repository);
  final PlanRepository _repository;

  TaskEither<PlanFailure, Unit> call(String sessionId) =>
    _repository.completeSession(sessionId);
}

// lib/features/plan/domain/use_cases/submit_feedback.dart
class SubmitFeedback {
  const SubmitFeedback(this._repository);
  final PlanRepository _repository;

  TaskEither<PlanFailure, Unit> call(SessionFeedback feedback) =>
    _repository.submitFeedback(feedback);
}
```

---

## 5. Capa de datos — implementaciones mock

```dart
// lib/features/plan/data/mock/mock_plan_data.dart
// Datos hardcoded. Unica fuente de verdad para el mock.

abstract class MockPlanData {
  static const String mockUserId = 'mock-user-1';
  static const String mockUserName = 'Carlos';
  static const String mockUserEmail = 'carlos@weekfit.app';

  static WeeklyPlan get activePlan => WeeklyPlan(
    id: 'plan-1',
    semanaNumero: 1,
    fechaInicio: DateTime(2025, 4, 28),
    fechaFin: DateTime(2025, 5, 4),
    sessions: [
      Session(
        id: 'session-1', nombre: 'Tren superior',
        diaNumero: 1, diaNombre: 'Lunes', duracionEstimadaMin: 45,
        estado: SessionEstado.completada,
        exercises: _upperBody('session-1'),
      ),
      Session(
        id: 'session-2', nombre: 'Piernas y glúteos',
        diaNumero: 3, diaNombre: 'Miércoles', duracionEstimadaMin: 45,
        exercises: _lowerBody('session-2'),
      ),
      Session(
        id: 'session-3', nombre: 'Core y cardio',
        diaNumero: 5, diaNombre: 'Viernes', duracionEstimadaMin: 30,
        exercises: _core('session-3'),
      ),
      Session(
        id: 'session-4', nombre: 'Full body',
        diaNumero: 6, diaNombre: 'Sábado', duracionEstimadaMin: 60,
        exercises: _fullBody('session-4'),
      ),
    ],
  );

  static List<Exercise> _upperBody(String sid) => [
    Exercise(id: 'e1', sessionId: sid, nombre: 'Press de banca con mancuernas', series: 4, repeticiones: 10, descansoSegundos: 60, orden: 1),
    Exercise(id: 'e2', sessionId: sid, nombre: 'Remo con mancuerna', series: 3, repeticiones: 12, descansoSegundos: 60, orden: 2),
    Exercise(id: 'e3', sessionId: sid, nombre: 'Press militar de pie', series: 3, repeticiones: 10, descansoSegundos: 60, orden: 3),
    Exercise(id: 'e4', sessionId: sid, nombre: 'Curl de bíceps', series: 3, repeticiones: 12, descansoSegundos: 45, orden: 4),
    Exercise(id: 'e5', sessionId: sid, nombre: 'Extensión de tríceps', series: 3, repeticiones: 12, descansoSegundos: 45, orden: 5),
  ];

  static List<Exercise> _lowerBody(String sid) => [
    Exercise(id: 'e6', sessionId: sid, nombre: 'Sentadilla con mancuernas', series: 4, repeticiones: 12, descansoSegundos: 90, orden: 1),
    Exercise(id: 'e7', sessionId: sid, nombre: 'Zancada alternada', series: 3, repeticiones: 10, descansoSegundos: 60, orden: 2),
    Exercise(id: 'e8', sessionId: sid, nombre: 'Peso muerto rumano', series: 3, repeticiones: 12, descansoSegundos: 90, orden: 3),
    Exercise(id: 'e9', sessionId: sid, nombre: 'Elevación de gemelos de pie', series: 4, repeticiones: 15, descansoSegundos: 45, orden: 4),
    Exercise(id: 'e10', sessionId: sid, nombre: 'Puente de glúteos', series: 3, repeticiones: 15, descansoSegundos: 45, orden: 5),
  ];

  static List<Exercise> _core(String sid) => [
    Exercise(id: 'e11', sessionId: sid, nombre: 'Plancha frontal', series: 3, repeticiones: 40, descansoSegundos: 30, orden: 1),
    Exercise(id: 'e12', sessionId: sid, nombre: 'Crunch abdominal', series: 3, repeticiones: 20, descansoSegundos: 30, orden: 2),
    Exercise(id: 'e13', sessionId: sid, nombre: 'Mountain climbers', series: 3, repeticiones: 30, descansoSegundos: 45, orden: 3),
    Exercise(id: 'e14', sessionId: sid, nombre: 'Plancha lateral', series: 3, repeticiones: 30, descansoSegundos: 30, orden: 4),
  ];

  static List<Exercise> _fullBody(String sid) => [
    Exercise(id: 'e15', sessionId: sid, nombre: 'Burpees', series: 3, repeticiones: 10, descansoSegundos: 60, orden: 1),
    Exercise(id: 'e16', sessionId: sid, nombre: 'Sentadilla con salto', series: 3, repeticiones: 12, descansoSegundos: 60, orden: 2),
    Exercise(id: 'e17', sessionId: sid, nombre: 'Flexiones', series: 4, repeticiones: 12, descansoSegundos: 60, orden: 3),
    Exercise(id: 'e18', sessionId: sid, nombre: 'Remo invertido', series: 3, repeticiones: 10, descansoSegundos: 60, orden: 4),
    Exercise(id: 'e19', sessionId: sid, nombre: 'Sentadilla goblet', series: 3, repeticiones: 15, descansoSegundos: 60, orden: 5),
    Exercise(id: 'e20', sessionId: sid, nombre: 'Press de hombros', series: 3, repeticiones: 12, descansoSegundos: 60, orden: 6),
  ];
}
```

```dart
// lib/features/plan/data/repositories/mock_plan_repository.dart
// Estado en memoria. Simula persistencia durante la sesión.

class MockPlanRepository implements PlanRepository {
  WeeklyPlan _plan = MockPlanData.activePlan;

  @override
  TaskEither<PlanFailure, WeeklyPlan> getActivePlan(String userId) =>
    TaskEither.right(_plan);

  @override
  TaskEither<PlanFailure, Unit> completeSession(String sessionId) {
    _plan = _plan.copyWith(
      sessions: _plan.sessions.map((s) =>
        s.id == sessionId ? s.copyWith(estado: SessionEstado.completada) : s
      ).toList(),
    );
    return TaskEither.right(unit);
  }

  @override
  TaskEither<PlanFailure, Unit> submitFeedback(SessionFeedback feedback) =>
    TaskEither.right(unit); // mock: simplemente ignora y confirma

  @override
  TaskEither<PlanFailure, WeeklyPlan> generatePlan(String userId) async* {
    await Future.delayed(const Duration(seconds: 2)); // simula latencia
    yield right(_plan);
  }
}

// lib/features/auth/data/repositories/mock_auth_repository.dart
class MockAuthRepository implements AuthRepository {
  AuthUser? _currentUser;

  @override
  TaskEither<AuthFailure, AuthUser> signUp({
    required String email, required String password, required String nombre,
  }) =>
    TaskEither.of(AuthUser(
      id: MockPlanData.mockUserId,
      email: email,
      nombre: nombre,
    ))
    ..run().then((result) => result.map((u) { _currentUser = u; return u; }));

  @override
  TaskEither<AuthFailure, AuthUser> signIn({
    required String email, required String password,
  }) =>
    TaskEither.of(AuthUser(
      id: MockPlanData.mockUserId,
      email: email,
      nombre: MockPlanData.mockUserName,
    ));

  @override
  TaskEither<AuthFailure, Unit> signOut() {
    _currentUser = null;
    return TaskEither.right(unit);
  }

  @override
  Option<AuthUser> getCurrentUser() => Option.fromNullable(_currentUser);
}
```

---

## 6. Providers con Riverpod codegen

```dart
// lib/features/plan/presentation/providers/plan_provider.dart

// Inyección de repositorio — permite override en tests
@Riverpod(keepAlive: true)
PlanRepository planRepository(PlanRepositoryRef ref) =>
  MockPlanRepository();

@Riverpod(keepAlive: true)
GetActivePlan getActivePlan(GetActivePlanRef ref) =>
  GetActivePlan(ref.watch(planRepositoryProvider));

// Estado del plan activo
@riverpod
class ActivePlan extends _$ActivePlan {
  @override
  Future<WeeklyPlan> build() async {
    final userId = ref.watch(currentUserProvider).valueOrNull?.id ?? '';
    final result = await ref
      .watch(getActivePlanProvider)
      .call(userId)
      .run();

    return result.fold(
      (failure) => throw failure,
      (plan) => plan,
    );
  }

  Future<void> completeSession(String sessionId) async {
    final repo = ref.read(planRepositoryProvider);
    final result = await repo.completeSession(sessionId).run();
    result.fold(
      (failure) => throw failure,
      (_) => ref.invalidateSelf(),
    );
  }

  Future<void> submitFeedback(SessionFeedback feedback) async {
    final repo = ref.read(planRepositoryProvider);
    await repo.submitFeedback(feedback).run();
  }
}

// lib/features/plan/presentation/providers/active_session_provider.dart
// Estado local de la sesión en curso. keepAlive: false (se destruye al salir)

@riverpod
class ActiveSessionExercises extends _$ActiveSessionExercises {
  @override
  List<Exercise> build(String sessionId) {
    // carga los exercises de la sesión desde el plan activo
    final plan = ref.watch(activePlanProvider).valueOrNull;
    return plan?.sessions
      .firstWhere((s) => s.id == sessionId, orElse: () => throw StateError('Session not found'))
      .exercises ?? [];
  }

  void toggle(String exerciseId) {
    state = [
      for (final e in state)
        if (e.id == exerciseId) e.copyWith(completado: !e.completado) else e,
    ];
  }

  bool get allCompleted => state.isNotEmpty && state.every((e) => e.completado);
}

// lib/features/auth/presentation/providers/auth_provider.dart
@Riverpod(keepAlive: true)
AuthRepository authRepository(AuthRepositoryRef ref) =>
  MockAuthRepository();

@riverpod
class CurrentUser extends _$CurrentUser {
  @override
  AsyncValue<AuthUser?> build() =>
    AsyncValue.data(ref.watch(authRepositoryProvider).getCurrentUser().toNullable());

  Future<void> signUp(String email, String password, String nombre) async {
    state = const AsyncValue.loading();
    final result = await ref
      .read(authRepositoryProvider)
      .signUp(email: email, password: password, nombre: nombre)
      .run();
    state = result.fold(
      (f) => AsyncValue.error(f, StackTrace.current),
      AsyncValue.data,
    );
  }

  Future<void> signIn(String email, String password) async {
    state = const AsyncValue.loading();
    final result = await ref
      .read(authRepositoryProvider)
      .signIn(email: email, password: password)
      .run();
    state = result.fold(
      (f) => AsyncValue.error(f, StackTrace.current),
      AsyncValue.data,
    );
  }
}
```

---

## 7. Navegación — typed routes con go_router

```dart
// lib/core/router/routes.dart
// Rutas tipadas: cada ruta es una clase, sin magic strings en la app.

part 'routes.g.dart';

@TypedGoRoute<WelcomeRoute>(path: '/')
class WelcomeRoute extends GoRouteData {
  const WelcomeRoute();
  @override Widget build(BuildContext context, GoRouterState state) => const WelcomeScreen();
}

@TypedGoRoute<RegisterRoute>(path: '/register')
class RegisterRoute extends GoRouteData {
  const RegisterRoute();
  @override Widget build(BuildContext context, GoRouterState state) => const RegisterScreen();
}

@TypedGoRoute<LoginRoute>(path: '/login')
class LoginRoute extends GoRouteData {
  const LoginRoute();
  @override Widget build(BuildContext context, GoRouterState state) => const LoginScreen();
}

@TypedGoRoute<OnboardingRoute>(path: '/onboarding')
class OnboardingRoute extends GoRouteData {
  const OnboardingRoute();
  @override Widget build(BuildContext context, GoRouterState state) => const OnboardingScreen();
}

@TypedGoRoute<GeneratingRoute>(path: '/generating')
class GeneratingRoute extends GoRouteData {
  const GeneratingRoute();
  @override Widget build(BuildContext context, GoRouterState state) => const GeneratingScreen();
}

@TypedGoRoute<HomeRoute>(path: '/home')
class HomeRoute extends GoRouteData {
  const HomeRoute();
  @override Widget build(BuildContext context, GoRouterState state) => const HomeScreen();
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
  @override Widget build(BuildContext context, GoRouterState state) =>
    SessionDetailScreen(sessionId: sessionId);
}

class ActiveSessionRoute extends GoRouteData {
  const ActiveSessionRoute({required this.sessionId});
  final String sessionId;
  @override Widget build(BuildContext context, GoRouterState state) =>
    ActiveSessionScreen(sessionId: sessionId);
}

class FeedbackRoute extends GoRouteData {
  const FeedbackRoute({required this.sessionId});
  final String sessionId;
  @override Widget build(BuildContext context, GoRouterState state) =>
    FeedbackScreen(sessionId: sessionId);
}
```

```dart
// lib/core/router/router.dart
@riverpod
GoRouter router(RouterRef ref) {
  final authState = ref.watch(currentUserProvider);

  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final isLoggedIn = authState.valueOrNull != null;
      final isOnAuth = ['/', '/login', '/register'].contains(state.matchedLocation);

      if (!isLoggedIn && !isOnAuth) return '/';
      if (isLoggedIn && isOnAuth) return '/home';
      return null;
    },
    routes: $appRoutes,    // generado por go_router_builder
  );
}
```

### Navegación en pantallas — usar rutas tipadas, nunca strings

```dart
// ✅ Correcto
SessionDetailRoute(sessionId: session.id).push(context);
HomeRoute().go(context);

// ❌ Incorrecto
context.push('/session/${session.id}');
context.go('/home');
```

---

## 8. Pantallas

### Patrón base — `HookConsumerWidget`

```dart
// Toda pantalla usa HookConsumerWidget (no StatefulWidget).
// Hooks para estado local efímero (controladores, animaciones).
// Providers para estado de app.

class RegisterScreen extends HookConsumerWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final emailCtrl    = useTextEditingController();
    final passwordCtrl = useTextEditingController();
    final confirmCtrl  = useTextEditingController();
    final isLoading    = useState(false);
    final emailError   = useState<String?>(null);
    final passwordError = useState<String?>(null);

    Future<void> onSubmit() async {
      // validación local
      if (!emailCtrl.text.contains('@')) {
        emailError.value = 'Email inválido';
        return;
      }
      if (passwordCtrl.text.length < 8) {
        passwordError.value = 'Mínimo 8 caracteres';
        return;
      }
      if (passwordCtrl.text != confirmCtrl.text) {
        passwordError.value = 'Las contraseñas no coinciden';
        return;
      }

      isLoading.value = true;
      await ref.read(currentUserProvider.notifier)
        .signUp(emailCtrl.text, passwordCtrl.text, 'Carlos'); // nombre mock
      isLoading.value = false;

      if (context.mounted) OnboardingRoute().go(context);
    }

    return Scaffold(/* ... */);
  }
}
```

### Manejo de AsyncValue en pantallas

```dart
// Patrón estándar para pantallas con datos async
ref.watch(activePlanProvider).when(
  loading: () => const Center(
    child: CircularProgressIndicator(color: AppColors.spark)),
  error: (error, _) => _ErrorView(
    message: error is Failure ? error.message : 'Error inesperado',
    onRetry: () => ref.invalidate(activePlanProvider),
  ),
  data: (plan) => _PlanContent(plan: plan),
);
```

### Especificación de pantallas

**WelcomeScreen**
- Logo "WeekFit" centrado (Sora, 40, bold)
- Tagline "Tu plan de entrenamiento, generado para ti." (Inter, bodyLarge, textSecondary)
- `PrimaryButton` "Crear cuenta" → `RegisterRoute().push(context)`
- `OutlinedAppButton` "Iniciar sesión" → `LoginRoute().push(context)`
- `SafeArea`, padding 24, sin scroll

**RegisterScreen / LoginScreen**
- `HookConsumerWidget` con `useTextEditingController()` para cada campo
- Validación local con `useState<String?>(null)` para cada error
- Error inline bajo el campo, color `AppColors.error`, Inter 12
- Cualquier input válido hace login. Al completar: `OnboardingRoute().go(context)` / `HomeRoute().go(context)`

**OnboardingScreen**
- `HookConsumerWidget` con `usePageController()`
- `PageView` interno (5 páginas, sin cambio de ruta)
- `StepIndicator` en parte superior
- `OnboardingOption` chips, selección exclusiva por paso
- "Siguiente" deshabilitado hasta seleccionar opción
- Respuestas guardadas en `onboardingProvider`
- Al finalizar paso 5: `GeneratingRoute().go(context)`

  | Paso | Key | Opciones |
  |---|---|---|
  | 1 | `nivel` | "Principiante" / "Intermedio" |
  | 2 | `objetivo` | "Perder grasa" / "Ganar músculo" / "Mantenerme en forma" |
  | 3 | `dias` | "2 días" / "3 días" / "4 días" / "5 días" |
  | 4 | `duracion` | "30 min" / "45 min" / "60 min" |
  | 5 | `equipamiento` | "Sin equipo" / "Mancuernas" / "Gimnasio" + TextField limitaciones |

**GeneratingScreen**
- `HookConsumerWidget` con `useEffect` para el delay
- `CircularProgressIndicator(color: AppColors.spark)`
- "Creando tu plan…" (Sora, headlineMedium) + subtexto
- `useEffect(() { Future.delayed(2.seconds, () => HomeRoute().go(context)); return null; }, const [])`

**HomeScreen**
- AppBar: "¡Hola, Carlos!" + badge "Semana 1"
- `WeeklyProgressBar` animada
- `ListView.separated` de `SessionCard`
- Tap → `SessionDetailRoute(sessionId: s.id).push(context)`

**SessionDetailScreen**
- AppBar con nombre sesión
- Chip duración, chip día
- `ListView` de `ExerciseRow` (solo lectura)
- `PrimaryButton` "Empezar sesión" fijo abajo
  - Navega a `ActiveSessionRoute(sessionId: sessionId).push(context)`

**ActiveSessionScreen**
- `ref.watch(activeSessionExercisesProvider(sessionId))`
- AppBar: nombre + "X / Y"
- `LinearProgressIndicator` color spark
- `ListView` de `ExerciseRow` con tap/checkbox
- Tap → `ref.read(activeSessionExercisesProvider(sessionId).notifier).toggle(id)`
- Botón "Finalizar sesión":
  - Si no todos completos → `showAdaptiveDialog` de confirmación
  - `ref.read(activePlanProvider.notifier).completeSession(sessionId)`
  - → `FeedbackRoute(sessionId: sessionId).go(context)`

**FeedbackScreen**
- Sin back button (feedback obligatorio)
- Emoji 🎉 + "¡Sesión completada!" (Sora, displayLarge)
- 3 `FeedbackChip` con `useState<Valoracion?>(null)`
- `TextField` opcional con contador `/500`
- Botón habilitado solo cuando `valoracion != null`
- Al guardar: `ref.read(activePlanProvider.notifier).submitFeedback(...)` → `HomeRoute().go(context)`

---

## 9. Sistema de diseño

### Colores

```dart
abstract final class AppColors {
  static const spark        = Color(0xFFB8FF3C);
  static const ember        = Color(0xFFFF6B35);
  static const sparkMuted   = Color(0x1FB8FF3C); // 12% alpha

  static const background     = Color(0xFFF9F9F9);
  static const surface        = Color(0xFFFFFFFF);
  static const surfaceVariant = Color(0xFFF2F2F2);
  static const border         = Color(0xFFE4E4E4);

  static const textPrimary   = Color(0xFF0D0D0D);
  static const textSecondary = Color(0xFF6B6B6B);
  static const textDisabled  = Color(0xFFB0B0B0);
  static const error         = Color(0xFFE03E3E);
}
```

### Tipografía

| Rol | Fuente | Size | Weight |
|---|---|---|---|
| displayLarge | Sora | 32 | 700 |
| headlineMedium | Sora | 22 | 600 |
| titleLarge | Sora | 18 | 600 |
| bodyLarge | Inter | 16 | 400 |
| bodyMedium | Inter | 14 | 400 |
| labelLarge | Inter | 14 | 600 |
| labelSmall | Inter | 12 | 500 |

### ThemeData

```dart
ThemeData buildTheme() => ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.light(
    primary: AppColors.spark,
    onPrimary: AppColors.textPrimary,
    secondary: AppColors.ember,
    surface: AppColors.surface,
    error: AppColors.error,
  ),
  scaffoldBackgroundColor: AppColors.background,
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.spark,
      foregroundColor: AppColors.textPrimary,
      disabledBackgroundColor: AppColors.border,
      disabledForegroundColor: AppColors.textDisabled,
      minimumSize: const Size(double.infinity, 56),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 0,
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: AppColors.textPrimary,
      side: const BorderSide(color: AppColors.border, width: 1.5),
      minimumSize: const Size(double.infinity, 56),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: AppColors.surfaceVariant,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.border)),
    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.spark, width: 2)),
    errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.error)),
  ),
);
```

### Componentes

**SessionCard** — radius 16.
- `pendiente`: fondo surface, borde border, sombra `BoxShadow(color: Color(0x0A000000), blurRadius: 8, offset: Offset(0,2))`
- `completada`: fondo spark, sin borde, `LucideIcons.checkCircle2`

**ExerciseRow** — icono `LucideIcons.dumbbell` en círculo surfaceVariant · nombre (bodyLarge) · chips "3 × 12" y "60s" (labelSmall, fondo surfaceVariant, radius full).
- `completado`: fondo sparkMuted, icono `LucideIcons.checkCircle2`

**OnboardingOption** — ancho completo, alto ≥56, radius 12, `AnimatedContainer` 200ms curves easeInOut.
- Sin sel.: borde border, fondo surface
- Seleccionado: borde spark 2px, fondo sparkMuted

**StepIndicator** — 5 dots, `AnimatedContainer` 200ms. Activo: spark 12px. Completado: spark 8px. Pendiente: border 8px.

**FeedbackChip** — alto 72, ancho completo, radius 12.
- `muyFacil` sel.: `Color(0xFFE8F4FD)`
- `justo` sel.: sparkMuted
- `muyDificil` sel.: `Color(0xFFFFF0EB)`

---

## 10. Reglas de código

### Generación de código
Cada vez que se modifiquen modelos `@freezed` o providers `@riverpod`, ejecutar:
```bash
dart run build_runner build --delete-conflicting-outputs
```

### Linting
El proyecto usa `very_good_analysis`. Respetar todas las reglas. No suprimir warnings sin justificación comentada.

### Reglas de estado
- `ref.watch` solo en `build()`. `ref.read` solo en callbacks/methods.
- Nunca `setState` en pantallas. `useState` de flutter_hooks para estado efímero de widget.
- Estado de app → Riverpod providers. Estado local de widget (animaciones, controladores, focus) → hooks.
- Providers con `keepAlive: true` solo si el estado debe sobrevivir al desmontaje (auth, plan). El resto se auto-disposa.

### Reglas de navegación
- Usar siempre rutas tipadas (`SessionDetailRoute(...).push(context)`).
- `go` para reemplazar el stack. `push` para apilar. `pop` para volver.
- Nunca strings de rutas en widgets.

### Reglas de error
- Las operaciones async devuelven `TaskEither<Failure, T>`. La UI hace `.fold(onError, onSuccess)`.
- La UI nunca usa `try/catch`. Las implementaciones de repositorio sí pueden usarlo internamente, envolviendo en `TaskEither.tryCatch`.
- Los mensajes de error mostrados al usuario son siempre en español, legibles, sin códigos técnicos.

### Reglas de arquitectura
- Domain no importa nada de Flutter (`dart:ui`, widgets, etc.).
- Data solo importa domain y dependencias externas (Supabase, HTTP... en el futuro).
- Presentation importa domain (entidades y use cases) y su propio bloque de providers.
- Un feature no importa la presentación de otro feature. Comunicación vía providers compartidos.

---

## 11. Orden de implementación

1. `pubspec.yaml` + `analysis_options.yaml` (very_good_analysis)
2. `AppColors`, `AppTextStyles`, `AppTheme`, `Failures`
3. Entidades `@freezed`: `Exercise`, `Session`, `WeeklyPlan`, `SessionFeedback`, `UserProfile`, `AuthUser`
4. Interfaces de repositorios
5. `MockPlanData` + implementaciones mock de repositorios
6. Use cases: `GetActivePlan`, `CompleteSession`, `SubmitFeedback`
7. Providers con codegen: `planRepository`, `activePlan`, `activeSessionExercises`, `currentUser`
8. Typed routes + router provider
9. Widgets compartidos: `PrimaryButton`, `OutlinedAppButton`, `SessionCard`, `ExerciseRow`, `OnboardingOption`, `StepIndicator`, `FeedbackChip`
10. Pantallas en orden del flujo

Ejecutar `build_runner` después del paso 3, 7 y 8.
