enum FitnessGoal { getFit, strength, loseWeight, energy }

enum FitnessLevel { beginner, intermediate, advanced }

enum Equipment { bodyweight, dumbbells, fullGym }

class Profile {
  final FitnessGoal goal;
  final int daysPerWeek;
  final FitnessLevel level;
  final Equipment equipment;
  final int minutesPerSession;
  final int currentStreak;

  const Profile({
    required this.goal,
    required this.daysPerWeek,
    required this.level,
    required this.equipment,
    required this.minutesPerSession,
    this.currentStreak = 0,
  });

  Profile copyWith({
    FitnessGoal? goal,
    int? daysPerWeek,
    FitnessLevel? level,
    Equipment? equipment,
    int? minutesPerSession,
    int? currentStreak,
  }) {
    return Profile(
      goal: goal ?? this.goal,
      daysPerWeek: daysPerWeek ?? this.daysPerWeek,
      level: level ?? this.level,
      equipment: equipment ?? this.equipment,
      minutesPerSession: minutesPerSession ?? this.minutesPerSession,
      currentStreak: currentStreak ?? this.currentStreak,
    );
  }
}
