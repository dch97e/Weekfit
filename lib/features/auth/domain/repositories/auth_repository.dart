import 'package:fitai/core/error/failures.dart';
import 'package:fitai/features/auth/domain/entities/auth_user.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class AuthRepository {
  TaskEither<AuthFailure, AuthUser> signUp({
    required String email,
    required String password,
    required String nombre,
  });

  TaskEither<AuthFailure, AuthUser> signIn({
    required String email,
    required String password,
  });

  TaskEither<AuthFailure, Unit> signOut();

  Option<AuthUser> getCurrentUser();
}
