import 'package:fitai/core/error/failures.dart';
import 'package:fitai/features/onboarding/domain/entities/user_profile.dart';
import 'package:fitai/features/onboarding/domain/repositories/profile_repository.dart';
import 'package:fpdart/fpdart.dart';

class MockProfileRepository implements ProfileRepository {
  UserProfile? _profile;

  @override
  TaskEither<PlanFailure, Unit> saveProfile(UserProfile profile) {
    _profile = profile;
    return TaskEither.right(unit);
  }

  @override
  TaskEither<PlanFailure, Option<UserProfile>> getProfile(String userId) =>
      TaskEither.right(Option.fromNullable(_profile));
}
