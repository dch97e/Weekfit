class SessionExercise {
  final String id;
  final String name;
  final int sets;
  final String reps; // Can be "12" or "45s" for timed exercises
  final String restDuration;
  final bool isCompleted;

  const SessionExercise({
    required this.id,
    required this.name,
    required this.sets,
    required this.reps,
    required this.restDuration,
    this.isCompleted = false,
  });

  SessionExercise copyWith({bool? isCompleted}) {
    return SessionExercise(
      id: id,
      name: name,
      sets: sets,
      reps: reps,
      restDuration: restDuration,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
