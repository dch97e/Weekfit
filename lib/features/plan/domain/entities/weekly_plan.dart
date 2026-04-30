import 'package:fitai/features/plan/domain/entities/session.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'weekly_plan.freezed.dart';

@freezed
class WeeklyPlan with _$WeeklyPlan {
  const factory WeeklyPlan({
    required String id,
    required int semanaNumero,
    required DateTime fechaInicio,
    required DateTime fechaFin,
    @Default(<Session>[]) List<Session> sessions,
  }) = _WeeklyPlan;

  const WeeklyPlan._();

  int get completadas =>
      sessions.where((s) => s.estado == SessionEstado.completada).length;

  int get total => sessions.length;

  double get progreso => total == 0 ? 0 : completadas / total;
}
