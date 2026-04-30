import 'package:fitai/features/auth/presentation/providers/auth_provider.dart';
import 'package:fitai/features/onboarding/data/repositories/mock_profile_repository.dart';
import 'package:fitai/features/onboarding/domain/entities/user_profile.dart';
import 'package:fitai/features/onboarding/domain/repositories/profile_repository.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'onboarding_provider.freezed.dart';
part 'onboarding_provider.g.dart';

@freezed
class OnboardingDraft with _$OnboardingDraft {
  const factory OnboardingDraft({
    Nivel? nivel,
    Objetivo? objetivo,
    int? diasPorSemana,
    int? duracionSesion,
    Equipamiento? equipamiento,
    String? limitaciones,
  }) = _OnboardingDraft;
}

@Riverpod(keepAlive: true)
ProfileRepository profileRepository(ProfileRepositoryRef ref) =>
    MockProfileRepository();

@riverpod
class OnboardingNotifier extends _$OnboardingNotifier {
  @override
  OnboardingDraft build() => const OnboardingDraft();

  void setNivel(Nivel value) => state = state.copyWith(nivel: value);

  void setObjetivo(Objetivo value) =>
      state = state.copyWith(objetivo: value);

  void setDiasPorSemana(int value) =>
      state = state.copyWith(diasPorSemana: value);

  void setDuracionSesion(int value) =>
      state = state.copyWith(duracionSesion: value);

  void setEquipamiento(Equipamiento value) =>
      state = state.copyWith(equipamiento: value);

  void setLimitaciones(String? value) =>
      state = state.copyWith(limitaciones: value);

  Future<void> save() async {
    final draft = state;
    final userId = ref.read(currentUserProvider).valueOrNull?.id;
    if (userId == null ||
        draft.nivel == null ||
        draft.objetivo == null ||
        draft.diasPorSemana == null ||
        draft.duracionSesion == null ||
        draft.equipamiento == null) {
      return;
    }
    final profile = UserProfile(
      userId: userId,
      nivel: draft.nivel!,
      objetivo: draft.objetivo!,
      diasPorSemana: draft.diasPorSemana!,
      duracionSesion: draft.duracionSesion!,
      equipamiento: draft.equipamiento!,
      limitaciones: draft.limitaciones,
    );
    await ref.read(profileRepositoryProvider).saveProfile(profile).run();
  }
}
