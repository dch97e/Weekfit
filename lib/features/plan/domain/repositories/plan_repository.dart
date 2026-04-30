import 'package:fitai/core/error/failures.dart';
import 'package:fitai/features/plan/domain/entities/session_feedback.dart';
import 'package:fitai/features/plan/domain/entities/weekly_plan.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class PlanRepository {
  TaskEither<PlanFailure, WeeklyPlan> getActivePlan(String userId);

  TaskEither<PlanFailure, Unit> completeSession(String sessionId);

  TaskEither<PlanFailure, Unit> submitFeedback(SessionFeedback feedback);

  TaskEither<PlanFailure, WeeklyPlan> generatePlan(String userId);
}
