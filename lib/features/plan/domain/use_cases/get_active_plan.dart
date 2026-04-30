import 'package:fitai/core/error/failures.dart';
import 'package:fitai/features/plan/domain/entities/weekly_plan.dart';
import 'package:fitai/features/plan/domain/repositories/plan_repository.dart';
import 'package:fpdart/fpdart.dart';

class GetActivePlan {
  const GetActivePlan(this._repository);

  final PlanRepository _repository;

  TaskEither<PlanFailure, WeeklyPlan> call(String userId) =>
      _repository.getActivePlan(userId);
}
