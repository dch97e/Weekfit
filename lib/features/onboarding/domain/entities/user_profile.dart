import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_profile.freezed.dart';

enum Nivel { principiante, intermedio }

enum Objetivo { perderGrasa, ganarMusculo, mantenerse }

enum Equipamiento { sinEquipo, mancuernas, gimnasio }

@freezed
class UserProfile with _$UserProfile {
  const factory UserProfile({
    required String userId,
    required Nivel nivel,
    required Objetivo objetivo,
    required int diasPorSemana,
    required int duracionSesion,
    required Equipamiento equipamiento,
    String? limitaciones,
  }) = _UserProfile;
}
