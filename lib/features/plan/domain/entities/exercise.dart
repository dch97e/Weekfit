import 'package:freezed_annotation/freezed_annotation.dart';

part 'exercise.freezed.dart';

@freezed
class Exercise with _$Exercise {
  const factory Exercise({
    required String id,
    required String sessionId,
    required String nombre,
    required String descripcion,
    required int series,
    required int repeticiones,
    required int descansoSegundos,
    required int orden,
    @Default(false) bool completado,
  }) = _Exercise;
}
