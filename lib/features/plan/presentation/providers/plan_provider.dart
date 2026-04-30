import 'package:fitai/features/auth/presentation/providers/auth_provider.dart';
import 'package:fitai/features/plan/data/repositories/mock_plan_repository.dart';
import 'package:fitai/features/plan/domain/entities/session_feedback.dart';
import 'package:fitai/features/plan/domain/entities/weekly_plan.dart';
import 'package:fitai/features/plan/domain/repositories/plan_repository.dart';
import 'package:fitai/features/plan/domain/use_cases/get_active_plan.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'plan_provider.g.dart';

@Riverpod(keepAlive: true)
PlanRepository planRepository(PlanRepositoryRef ref) => MockPlanRepository();

@Riverpod(keepAlive: true)
GetActivePlan getActivePlan(GetActivePlanRef ref) =>
    GetActivePlan(ref.watch(planRepositoryProvider));

@Riverpod(keepAlive: true)
class ActivePlan extends _$ActivePlan {
  @override
  Future<WeeklyPlan> build() async {
    final userId = ref.watch(currentUserProvider).valueOrNull?.id ?? '';
    final result = await ref.watch(getActivePlanProvider).call(userId).run();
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
