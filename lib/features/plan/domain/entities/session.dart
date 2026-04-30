import 'package:fitai/features/plan/domain/entities/exercise.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'session.freezed.dart';

enum SessionEstado { pendiente, completada }

@freezed
class Session with _$Session {
  const factory Session({
    required String id,
    required String nombre,
    required int diaNumero,
    required String diaNombre,
    required int duracionEstimadaMin,
    @Default(SessionEstado.pendiente) SessionEstado estado,
    @Default(<Exercise>[]) List<Exercise> exercises,
  }) = _Session;
}
