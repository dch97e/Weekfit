import 'workout_session.dart';

class WeeklyPlan {
  final String id;
  final int weekNumber;
  final DateTime startDate;
  final DateTime endDate;
  final List<WorkoutSession> sessions;

  const WeeklyPlan({
    required this.id,
    required this.weekNumber,
    required this.startDate,
    required this.endDate,
    required this.sessions,
  });

  int get completedCount => sessions.where((s) => s.isCompleted).length;
  int get totalTrainingDays => sessions.where((s) => !s.isRestDay).length;
  double get progressPercent =>
      totalTrainingDays == 0 ? 0 : completedCount / totalTrainingDays;
}
