import 'package:fitai/core/error/failures.dart';
import 'package:fitai/features/plan/domain/repositories/plan_repository.dart';
import 'package:fpdart/fpdart.dart';

class CompleteSession {
  const CompleteSession(this._repository);

  final PlanRepository _repository;

  TaskEither<PlanFailure, Unit> call(String sessionId) =>
      _repository.completeSession(sessionId);
}
