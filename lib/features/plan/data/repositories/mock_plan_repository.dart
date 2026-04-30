import 'package:fitai/core/error/failures.dart';
import 'package:fitai/features/plan/data/mock/mock_plan_data.dart';
import 'package:fitai/features/plan/domain/entities/session.dart';
import 'package:fitai/features/plan/domain/entities/session_feedback.dart';
import 'package:fitai/features/plan/domain/entities/weekly_plan.dart';
import 'package:fitai/features/plan/domain/repositories/plan_repository.dart';
import 'package:fpdart/fpdart.dart';

class MockPlanRepository implements PlanRepository {
  WeeklyPlan _plan = MockPlanData.activePlan;

  @override
  TaskEither<PlanFailure, WeeklyPlan> getActivePlan(String userId) =>
      TaskEither.right(_plan);

  @override
  TaskEither<PlanFailure, Unit> completeSession(String sessionId) {
    _plan = _plan.copyWith(
      sessions: _plan.sessions
          .map(
            (s) => s.id == sessionId
                ? s.copyWith(estado: SessionEstado.completada)
                : s,
          )
          .toList(),
    );
    return TaskEither.right(unit);
  }

  @override
  TaskEither<PlanFailure, Unit> submitFeedback(SessionFeedback feedback) =>
      TaskEither.right(unit);

  @override
  TaskEither<PlanFailure, WeeklyPlan> generatePlan(String userId) =>
      TaskEither(() async {
        await Future<void>.delayed(const Duration(seconds: 2));
        return right(_plan);
      });
}
