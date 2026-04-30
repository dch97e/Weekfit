import 'package:fitai/features/auth/data/repositories/mock_auth_repository.dart';
import 'package:fitai/features/auth/domain/entities/auth_user.dart';
import 'package:fitai/features/auth/domain/repositories/auth_repository.dart';
import 'package:fitai/features/plan/data/mock/mock_plan_data.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_provider.g.dart';

const _debugMockUser = AuthUser(
  id: MockPlanData.mockUserId,
  email: MockPlanData.mockUserEmail,
  nombre: MockPlanData.mockUserName,
);

@Riverpod(keepAlive: true)
AuthRepository authRepository(AuthRepositoryRef ref) => MockAuthRepository(
      initialUser: kDebugMode ? _debugMockUser : null,
    );

@Riverpod(keepAlive: true)
class CurrentUser extends _$CurrentUser {
  @override
  AsyncValue<AuthUser?> build() => AsyncValue.data(
        ref.watch(authRepositoryProvider).getCurrentUser().toNullable(),
      );

  Future<void> signUp(String email, String password, String nombre) async {
    state = const AsyncValue.loading();
    final result = await ref
        .read(authRepositoryProvider)
        .signUp(email: email, password: password, nombre: nombre)
        .run();
    state = result.fold(
      (f) => AsyncValue.error(f, StackTrace.current),
      AsyncValue.data,
    );
  }

  Future<void> signIn(String email, String password) async {
    state = const AsyncValue.loading();
    final result = await ref
        .read(authRepositoryProvider)
        .signIn(email: email, password: password)
        .run();
    state = result.fold(
      (f) => AsyncValue.error(f, StackTrace.current),
      AsyncValue.data,
    );
  }

  Future<void> signOut() async {
    await ref.read(authRepositoryProvider).signOut().run();
    state = const AsyncValue.data(null);
  }
}
