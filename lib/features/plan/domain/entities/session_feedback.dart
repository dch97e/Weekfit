import 'package:freezed_annotation/freezed_annotation.dart';

part 'session_feedback.freezed.dart';

enum Valoracion { muyFacil, justo, muyDificil }

@freezed
class SessionFeedback with _$SessionFeedback {
  const factory SessionFeedback({
    required String sessionId,
    required Valoracion valoracion,
    String? comentario,
  }) = _SessionFeedback;
}
