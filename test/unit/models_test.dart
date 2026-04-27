import 'package:flutter_test/flutter_test.dart';
import 'package:fitai/domain/models/user.dart';
import 'package:fitai/domain/models/profile.dart';
import 'package:fitai/domain/models/weekly_plan.dart';
import 'package:fitai/domain/models/workout_session.dart';
import 'package:fitai/domain/models/session_exercise.dart';
import 'package:fitai/domain/models/session_feedback.dart';

void main() {
  group('User', () {
    test('creates with required fields', () {
      final user = User(
        id: '1',
        name: 'Ana',
        email: 'ana@test.com',
        createdAt: DateTime(2024, 1, 1),
      );
      expect(user.id, '1');
      expect(user.name, 'Ana');
      expect(user.email, 'ana@test.com');
    });

    test('copyWith overrides specified fields', () {
      final user = User(
        id: '1',
        name: 'Ana',
        email: 'ana@test.com',
        createdAt: DateTime(2024, 1, 1),
      );
      final updated = user.copyWith(name: 'María');
      expect(updated.name, 'María');
      expect(updated.email, 'ana@test.com');
      expect(updated.id, '1');
    });
  });

  group('Profile', () {
    test('creates with all onboarding fields', () {
      const profile = Profile(
        goal: FitnessGoal.getFit,
        daysPerWeek: 4,
        level: FitnessLevel.beginner,
        equipment: Equipment.dumbbells,
        minutesPerSession: 30,
      );
      expect(profile.goal, FitnessGoal.getFit);
      expect(profile.daysPerWeek, 4);
      expect(profile.currentStreak, 0);
    });

    test('copyWith updates streak', () {
      const profile = Profile(
        goal: FitnessGoal.strength,
        daysPerWeek: 3,
        level: FitnessLevel.intermediate,
        equipment: Equipment.fullGym,
        minutesPerSession: 45,
      );
      final updated = profile.copyWith(currentStreak: 5);
      expect(updated.currentStreak, 5);
      expect(updated.goal, FitnessGoal.strength);
    });
  });

  group('WorkoutSession', () {
    test('isCompleted returns true for done state', () {
      final session = WorkoutSession(
        id: 's1',
        title: 'Cardio',
        emoji: '🏃',
        durationMinutes: 30,
        equipment: 'None',
        level: 'Beginner',
        estimatedCalories: 200,
        date: DateTime.now(),
        state: SessionState.done,
      );
      expect(session.isCompleted, true);
      expect(session.isToday, false);
    });

    test('isToday returns true for today state', () {
      final session = WorkoutSession(
        id: 's2',
        title: 'Strength',
        emoji: '💪',
        durationMinutes: 35,
        equipment: 'Dumbbells',
        level: 'Intermediate',
        estimatedCalories: 280,
        date: DateTime.now(),
        state: SessionState.today,
      );
      expect(session.isToday, true);
      expect(session.isCompleted, false);
    });

    test('meta returns formatted string for training days', () {
      final session = WorkoutSession(
        id: 's3',
        title: 'Upper body',
        emoji: '💪',
        durationMinutes: 35,
        equipment: 'Dumbbells',
        level: 'Intermediate',
        estimatedCalories: 280,
        date: DateTime.now(),
        state: SessionState.pending,
      );
      expect(session.meta, '35 min · Dumbbells');
    });

    test('meta returns empty string for rest days', () {
      final session = WorkoutSession(
        id: 's4',
        title: 'Rest',
        emoji: '🌿',
        durationMinutes: 0,
        equipment: '',
        level: '',
        estimatedCalories: 0,
        date: DateTime.now(),
        state: SessionState.pending,
        isRestDay: true,
      );
      expect(session.meta, '');
    });

    test('copyWith updates state and preserves other fields', () {
      final session = WorkoutSession(
        id: 's5',
        title: 'Cardio',
        emoji: '🏃',
        durationMinutes: 30,
        equipment: 'None',
        level: 'Beginner',
        estimatedCalories: 200,
        date: DateTime.now(),
        state: SessionState.pending,
      );
      final completed = session.copyWith(state: SessionState.done);
      expect(completed.isCompleted, true);
      expect(completed.title, 'Cardio');
    });
  });

  group('WeeklyPlan', () {
    test('calculates progress correctly', () {
      final now = DateTime.now();
      final plan = WeeklyPlan(
        id: 'p1',
        weekNumber: 1,
        startDate: now,
        endDate: now.add(const Duration(days: 6)),
        sessions: [
          WorkoutSession(
            id: 's1',
            title: 'A',
            emoji: '💪',
            durationMinutes: 30,
            equipment: '',
            level: '',
            estimatedCalories: 200,
            date: now,
            state: SessionState.done,
          ),
          WorkoutSession(
            id: 's2',
            title: 'B',
            emoji: '💪',
            durationMinutes: 30,
            equipment: '',
            level: '',
            estimatedCalories: 200,
            date: now.add(const Duration(days: 1)),
            state: SessionState.today,
          ),
          WorkoutSession(
            id: 's3',
            title: 'Rest',
            emoji: '🌿',
            durationMinutes: 0,
            equipment: '',
            level: '',
            estimatedCalories: 0,
            date: now.add(const Duration(days: 2)),
            state: SessionState.pending,
            isRestDay: true,
          ),
        ],
      );
      expect(plan.completedCount, 1);
      expect(plan.totalTrainingDays, 2);
      expect(plan.progressPercent, 0.5);
    });

    test('progressPercent returns 0 for all rest days', () {
      final now = DateTime.now();
      final plan = WeeklyPlan(
        id: 'p2',
        weekNumber: 1,
        startDate: now,
        endDate: now.add(const Duration(days: 6)),
        sessions: [
          WorkoutSession(
            id: 's1',
            title: 'Rest',
            emoji: '🌿',
            durationMinutes: 0,
            equipment: '',
            level: '',
            estimatedCalories: 0,
            date: now,
            state: SessionState.pending,
            isRestDay: true,
          ),
        ],
      );
      expect(plan.progressPercent, 0);
    });
  });

  group('SessionExercise', () {
    test('copyWith toggles completion', () {
      const exercise = SessionExercise(
        id: 'ex1',
        name: 'Bench press',
        sets: 4,
        reps: '8',
        restDuration: '90s',
      );
      expect(exercise.isCompleted, false);
      final completed = exercise.copyWith(isCompleted: true);
      expect(completed.isCompleted, true);
      expect(completed.name, 'Bench press');
    });
  });

  group('SessionFeedback', () {
    test('creates with all fields', () {
      final feedback = SessionFeedback(
        sessionId: 's1',
        rating: FeedbackRating.right,
        submittedAt: DateTime(2024, 3, 15),
      );
      expect(feedback.rating, FeedbackRating.right);
      expect(feedback.sessionId, 's1');
    });
  });
}
