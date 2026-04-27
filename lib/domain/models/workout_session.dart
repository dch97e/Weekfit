import 'session_exercise.dart';
import 'session_feedback.dart';

enum SessionState { pending, today, done }

class WorkoutSession {
  final String id;
  final String title;
  final String emoji;
  final int durationMinutes;
  final String equipment;
  final String level;
  final int estimatedCalories;
  final String? coachNote;
  final DateTime date;
  final SessionState state;
  final bool isRestDay;
  final List<SessionExercise> exercises;
  final SessionFeedback? feedback;

  const WorkoutSession({
    required this.id,
    required this.title,
    required this.emoji,
    required this.durationMinutes,
    required this.equipment,
    required this.level,
    required this.estimatedCalories,
    this.coachNote,
    required this.date,
    required this.state,
    this.isRestDay = false,
    this.exercises = const [],
    this.feedback,
  });

  bool get isCompleted => state == SessionState.done;
  bool get isToday => state == SessionState.today;

  String get meta {
    if (isRestDay) return '';
    return '$durationMinutes min · $equipment';
  }

  WorkoutSession copyWith({
    SessionState? state,
    SessionFeedback? feedback,
    List<SessionExercise>? exercises,
  }) {
    return WorkoutSession(
      id: id,
      title: title,
      emoji: emoji,
      durationMinutes: durationMinutes,
      equipment: equipment,
      level: level,
      estimatedCalories: estimatedCalories,
      coachNote: coachNote,
      date: date,
      state: state ?? this.state,
      isRestDay: isRestDay,
      exercises: exercises ?? this.exercises,
      feedback: feedback ?? this.feedback,
    );
  }
}
