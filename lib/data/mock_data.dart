import '../domain/models/session_exercise.dart';
import '../domain/models/workout_session.dart';
import '../domain/models/weekly_plan.dart';

class MockData {
  MockData._();

  static final List<SessionExercise> upperBodyExercises = [
    const SessionExercise(
      id: 'ex1',
      name: 'Press de banca con mancuernas',
      sets: 4,
      reps: '8',
      restDuration: '90s',
    ),
    const SessionExercise(
      id: 'ex2',
      name: 'Remo inclinado',
      sets: 4,
      reps: '10',
      restDuration: '60s',
    ),
    const SessionExercise(
      id: 'ex3',
      name: 'Press militar',
      sets: 3,
      reps: '10',
      restDuration: '60s',
    ),
    const SessionExercise(
      id: 'ex4',
      name: 'Curl de bíceps',
      sets: 3,
      reps: '12',
      restDuration: '45s',
    ),
    const SessionExercise(
      id: 'ex5',
      name: 'Extensión de tríceps',
      sets: 3,
      reps: '12',
      restDuration: '45s',
    ),
    const SessionExercise(
      id: 'ex6',
      name: 'Plancha',
      sets: 3,
      reps: '45s',
      restDuration: '30s',
    ),
  ];

  static final List<SessionExercise> lowerBodyExercises = [
    const SessionExercise(
      id: 'ex7',
      name: 'Sentadilla goblet',
      sets: 4,
      reps: '10',
      restDuration: '90s',
    ),
    const SessionExercise(
      id: 'ex8',
      name: 'Peso muerto rumano',
      sets: 4,
      reps: '10',
      restDuration: '90s',
    ),
    const SessionExercise(
      id: 'ex9',
      name: 'Zancadas',
      sets: 3,
      reps: '12',
      restDuration: '60s',
    ),
    const SessionExercise(
      id: 'ex10',
      name: 'Elevaciones de gemelo',
      sets: 3,
      reps: '15',
      restDuration: '45s',
    ),
  ];

  static WeeklyPlan get samplePlan {
    final now = DateTime.now();
    final monday = now.subtract(Duration(days: now.weekday - 1));

    return WeeklyPlan(
      id: 'plan_1',
      weekNumber: 4,
      startDate: monday,
      endDate: monday.add(const Duration(days: 6)),
      sessions: [
        WorkoutSession(
          id: 's1',
          title: 'Cardio suave',
          emoji: '🚶',
          durationMinutes: 28,
          equipment: 'Calentamiento',
          level: 'Principiante',
          estimatedCalories: 180,
          date: monday,
          state: SessionState.done,
          exercises: const [],
        ),
        WorkoutSession(
          id: 's2',
          title: 'Fuerza tren inferior',
          emoji: '🦵',
          durationMinutes: 40,
          equipment: 'Mancuernas',
          level: 'Intermedio',
          estimatedCalories: 320,
          date: monday.add(const Duration(days: 1)),
          state: SessionState.done,
          exercises: lowerBodyExercises,
        ),
        WorkoutSession(
          id: 's3',
          title: 'Movilidad',
          emoji: '🧘',
          durationMinutes: 20,
          equipment: 'Sin equipo',
          level: 'Principiante',
          estimatedCalories: 100,
          date: monday.add(const Duration(days: 2)),
          state: SessionState.done,
          exercises: const [],
        ),
        WorkoutSession(
          id: 's4',
          title: 'Fuerza tren superior',
          emoji: '💪',
          durationMinutes: 35,
          equipment: 'Mancuernas',
          level: 'Intermedio',
          estimatedCalories: 280,
          coachNote:
              'Subimos un poco la intensidad esta semana porque dijiste que la última te quedó corta. Tú puedes.',
          date: monday.add(const Duration(days: 3)),
          state: SessionState.today,
          exercises: upperBodyExercises,
        ),
        WorkoutSession(
          id: 's5',
          title: 'Descanso',
          emoji: '🌿',
          durationMinutes: 0,
          equipment: '',
          level: '',
          estimatedCalories: 0,
          date: monday.add(const Duration(days: 4)),
          state: SessionState.pending,
          isRestDay: true,
          exercises: const [],
        ),
        WorkoutSession(
          id: 's6',
          title: 'Cardio largo',
          emoji: '🏃',
          durationMinutes: 45,
          equipment: 'Al aire libre',
          level: 'Intermedio',
          estimatedCalories: 400,
          date: monday.add(const Duration(days: 5)),
          state: SessionState.pending,
          exercises: const [],
        ),
        WorkoutSession(
          id: 's7',
          title: 'Descanso',
          emoji: '🌿',
          durationMinutes: 0,
          equipment: '',
          level: '',
          estimatedCalories: 0,
          date: monday.add(const Duration(days: 6)),
          state: SessionState.pending,
          isRestDay: true,
          exercises: const [],
        ),
      ],
    );
  }
}
