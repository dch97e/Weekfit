import '../../domain/models/session_feedback.dart';
import '../../domain/models/workout_session.dart';
import '../../domain/repositories/session_repository.dart';
import '../mock_data.dart';

class MockSessionRepository implements SessionRepository {
  @override
  Future<WorkoutSession> getSession(String id) async {
    final sessions = MockData.samplePlan.sessions;
    return sessions.firstWhere((s) => s.id == id);
  }

  @override
  Future<void> completeSession(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
  }

  @override
  Future<void> submitFeedback(String sessionId, FeedbackRating rating) async {
    await Future.delayed(const Duration(milliseconds: 300));
  }
}
