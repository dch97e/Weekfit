import 'package:fitai/core/error/failures.dart';
import 'package:fitai/features/plan/domain/entities/session_feedback.dart';
import 'package:fitai/features/plan/domain/repositories/plan_repository.dart';
import 'package:fpdart/fpdart.dart';

class SubmitFeedback {
  const SubmitFeedback(this._repository);

  final PlanRepository _repository;

  TaskEither<PlanFailure, Unit> call(SessionFeedback feedback) =>
      _repository.submitFeedback(feedback);
}
