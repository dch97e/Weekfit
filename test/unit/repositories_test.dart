import 'package:flutter_test/flutter_test.dart';
import 'package:fitai/data/mock/mock_auth_repository.dart';
import 'package:fitai/data/mock/mock_plan_repository.dart';
import 'package:fitai/data/mock/mock_session_repository.dart';
import 'package:fitai/domain/models/profile.dart';
import 'package:fitai/domain/models/session_feedback.dart';

void main() {
  group('MockAuthRepository', () {
    late MockAuthRepository repo;

    setUp(() => repo = MockAuthRepository());

    test('getCurrentUser returns null initially', () async {
      expect(await repo.getCurrentUser(), isNull);
    });

    test('login sets current user', () async {
      final user = await repo.login(email: 'a@b.com', password: '123456');
      expect(user.email, 'a@b.com');
      expect(await repo.getCurrentUser(), isNotNull);
    });

    test('register sets current user with name', () async {
      final user = await repo.register(
        name: 'Ana',
        email: 'ana@test.com',
        password: '123456',
      );
      expect(user.name, 'Ana');
      expect(user.email, 'ana@test.com');
    });

    test('logout clears current user', () async {
      await repo.login(email: 'a@b.com', password: '123456');
      await repo.logout();
      expect(await repo.getCurrentUser(), isNull);
    });
  });

  group('MockPlanRepository', () {
    late MockPlanRepository repo;

    setUp(() => repo = MockPlanRepository());

    test('getCurrentPlan returns null initially', () async {
      expect(await repo.getCurrentPlan(), isNull);
    });

    test('generatePlan returns a plan and stores it', () async {
      const profile = Profile(
        goal: FitnessGoal.getFit,
        daysPerWeek: 4,
        level: FitnessLevel.beginner,
        equipment: Equipment.dumbbells,
        minutesPerSession: 30,
      );
      final plan = await repo.generatePlan(profile);
      expect(plan.sessions, isNotEmpty);
      expect(await repo.getCurrentPlan(), isNotNull);
    });
  });

  group('MockSessionRepository', () {
    late MockSessionRepository repo;

    setUp(() => repo = MockSessionRepository());

    test('getSession returns session by id', () async {
      final session = await repo.getSession('s1');
      expect(session.id, 's1');
    });

    test('completeSession does not throw', () async {
      await expectLater(repo.completeSession('s1'), completes);
    });

    test('submitFeedback does not throw', () async {
      await expectLater(
        repo.submitFeedback('s1', FeedbackRating.right),
        completes,
      );
    });
  });
}
