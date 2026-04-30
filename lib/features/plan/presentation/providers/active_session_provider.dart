import 'package:fitai/features/plan/domain/entities/exercise.dart';
import 'package:fitai/features/plan/presentation/providers/plan_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'active_session_provider.g.dart';

@riverpod
class ActiveSessionExercises extends _$ActiveSessionExercises {
  @override
  List<Exercise> build(String sessionId) {
    final plan = ref.watch(activePlanProvider).valueOrNull;
    if (plan == null) return const [];
    final session = plan.sessions.firstWhere(
      (s) => s.id == sessionId,
      orElse: () => throw StateError('Session not found: $sessionId'),
    );
    return session.exercises;
  }

  void toggle(String exerciseId) {
    state = [
      for (final e in state)
        if (e.id == exerciseId) e.copyWith(completado: !e.completado) else e,
    ];
  }

  bool get allCompleted =>
      state.isNotEmpty && state.every((e) => e.completado);
}
