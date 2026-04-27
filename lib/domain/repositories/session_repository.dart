import '../models/session_feedback.dart';
import '../models/workout_session.dart';

abstract class SessionRepository {
  Future<WorkoutSession> getSession(String id);
  Future<void> completeSession(String id);
  Future<void> submitFeedback(String sessionId, FeedbackRating rating);
}
