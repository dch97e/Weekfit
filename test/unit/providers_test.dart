import 'package:flutter_test/flutter_test.dart';
import 'package:fitai/data/mock/mock_auth_repository.dart';
import 'package:fitai/data/mock/mock_plan_repository.dart';
import 'package:fitai/data/mock/mock_session_repository.dart';
import 'package:fitai/domain/models/profile.dart';
import 'package:fitai/domain/models/session_feedback.dart';
import 'package:fitai/presentation/providers/auth_provider.dart';
import 'package:fitai/presentation/providers/onboarding_provider.dart';
import 'package:fitai/presentation/providers/plan_provider.dart';
import 'package:fitai/presentation/providers/session_provider.dart';

void main() {
  group('AuthProvider', () {
    late AuthProvider provider;

    setUp(() => provider = AuthProvider(MockAuthRepository()));

    test('initial state is not authenticated', () {
      expect(provider.isAuthenticated, false);
      expect(provider.isLoading, false);
      expect(provider.error, isNull);
    });

    test('login sets user on success', () async {
      final result = await provider.login(email: 'a@b.com', password: '123456');
      expect(result, true);
      expect(provider.isAuthenticated, true);
      expect(provider.user?.email, 'a@b.com');
    });

    test('register sets user on success', () async {
      final result = await provider.register(
        name: 'Ana',
        email: 'ana@test.com',
        password: '123456',
      );
      expect(result, true);
      expect(provider.user?.name, 'Ana');
    });

    test('logout clears user', () async {
      await provider.login(email: 'a@b.com', password: '123456');
      await provider.logout();
      expect(provider.isAuthenticated, false);
    });
  });

  group('OnboardingProvider', () {
    late OnboardingProvider provider;

    setUp(() => provider = OnboardingProvider());

    test('starts at step 0', () {
      expect(provider.currentStep, 0);
      expect(provider.canContinue, false);
    });

    test('canContinue after setting goal', () {
      provider.setGoal(FitnessGoal.getFit);
      expect(provider.canContinue, true);
    });

    test('nextStep increments', () {
      provider.setGoal(FitnessGoal.getFit);
      provider.nextStep();
      expect(provider.currentStep, 1);
    });

    test('previousStep decrements', () {
      provider.setGoal(FitnessGoal.getFit);
      provider.nextStep();
      provider.previousStep();
      expect(provider.currentStep, 0);
    });

    test('previousStep does nothing at step 0', () {
      provider.previousStep();
      expect(provider.currentStep, 0);
    });

    test('isLastStep at step 4', () {
      provider.setGoal(FitnessGoal.getFit);
      for (var i = 0; i < 4; i++) {
        provider.nextStep();
      }
      expect(provider.isLastStep, true);
    });

    test('buildProfile creates profile from answers', () {
      provider.setGoal(FitnessGoal.strength);
      provider.setDaysPerWeek(4);
      provider.setLevel(FitnessLevel.intermediate);
      provider.setEquipment(Equipment.dumbbells);
      provider.setMinutesPerSession(30);

      final profile = provider.buildProfile();
      expect(profile.goal, FitnessGoal.strength);
      expect(profile.daysPerWeek, 4);
      expect(profile.level, FitnessLevel.intermediate);
      expect(profile.equipment, Equipment.dumbbells);
      expect(profile.minutesPerSession, 30);
    });

    test('reset clears all state', () {
      provider.setGoal(FitnessGoal.energy);
      provider.nextStep();
      provider.reset();
      expect(provider.currentStep, 0);
      expect(provider.goal, isNull);
    });
  });

  group('PlanProvider', () {
    late PlanProvider provider;

    setUp(() => provider = PlanProvider(MockPlanRepository()));

    test('initial state has no plan', () {
      expect(provider.hasPlan, false);
      expect(provider.isGenerating, false);
    });

    test('generatePlan sets plan', () async {
      const profile = Profile(
        goal: FitnessGoal.getFit,
        daysPerWeek: 4,
        level: FitnessLevel.beginner,
        equipment: Equipment.bodyweight,
        minutesPerSession: 20,
      );
      await provider.generatePlan(profile);
      expect(provider.hasPlan, true);
      expect(provider.currentPlan!.sessions, isNotEmpty);
    });
  });

  group('SessionProvider', () {
    late SessionProvider provider;

    setUp(() => provider = SessionProvider(MockSessionRepository()));

    test('initial state has no session', () {
      expect(provider.currentSession, isNull);
      expect(provider.currentExerciseIndex, 0);
    });

    test('loadSession sets current session', () async {
      await provider.loadSession('s4');
      expect(provider.currentSession, isNotNull);
      expect(provider.currentSession!.id, 's4');
    });

    test('nextExercise increments index', () async {
      await provider.loadSession('s4');
      provider.nextExercise();
      expect(provider.currentExerciseIndex, 1);
    });

    test('completeSession marks completed', () async {
      await provider.loadSession('s4');
      await provider.completeSession();
      expect(provider.isCompleted, true);
    });

    test('submitFeedback does not throw', () async {
      await provider.loadSession('s4');
      await expectLater(
        provider.submitFeedback(FeedbackRating.right),
        completes,
      );
    });

    test('reset clears state', () async {
      await provider.loadSession('s4');
      provider.reset();
      expect(provider.currentSession, isNull);
      expect(provider.currentExerciseIndex, 0);
    });
  });
}
