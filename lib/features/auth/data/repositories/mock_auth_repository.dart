import 'package:fitai/core/error/failures.dart';
import 'package:fitai/features/auth/domain/entities/auth_user.dart';
import 'package:fitai/features/auth/domain/repositories/auth_repository.dart';
import 'package:fitai/features/plan/data/mock/mock_plan_data.dart';
import 'package:fpdart/fpdart.dart';

class MockAuthRepository implements AuthRepository {
  MockAuthRepository({AuthUser? initialUser}) : _currentUser = initialUser;

  AuthUser? _currentUser;

  @override
  TaskEither<AuthFailure, AuthUser> signUp({
    required String email,
    required String password,
    required String nombre,
  }) {
    final user = AuthUser(
      id: MockPlanData.mockUserId,
      email: email,
      nombre: nombre,
    );
    _currentUser = user;
    return TaskEither.right(user);
  }

  @override
  TaskEither<AuthFailure, AuthUser> signIn({
    required String email,
    required String password,
  }) {
    final user = AuthUser(
      id: MockPlanData.mockUserId,
      email: email,
      nombre: MockPlanData.mockUserName,
    );
    _currentUser = user;
    return TaskEither.right(user);
  }

  @override
  TaskEither<AuthFailure, Unit> signOut() {
    _currentUser = null;
    return TaskEither.right(unit);
  }

  @override
  Option<AuthUser> getCurrentUser() => Option.fromNullable(_currentUser);
}
