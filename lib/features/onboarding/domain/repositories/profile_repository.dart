import 'package:fitai/core/error/failures.dart';
import 'package:fitai/features/onboarding/domain/entities/user_profile.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class ProfileRepository {
  TaskEither<PlanFailure, Unit> saveProfile(UserProfile profile);

  TaskEither<PlanFailure, Option<UserProfile>> getProfile(String userId);
}
