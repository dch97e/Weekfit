import 'package:flutter/foundation.dart';

import '../../domain/models/session_feedback.dart';
import '../../domain/models/workout_session.dart';
import '../../domain/repositories/session_repository.dart';

class SessionProvider extends ChangeNotifier {
  final SessionRepository _repository;

  SessionProvider(this._repository);

  WorkoutSession? _currentSession;
  int _currentExerciseIndex = 0;
  bool _isCompleted = false;

  WorkoutSession? get currentSession => _currentSession;
  int get currentExerciseIndex => _currentExerciseIndex;
  bool get isCompleted => _isCompleted;

  int get totalExercises => _currentSession?.exercises.length ?? 0;
  bool get isLastExercise => _currentExerciseIndex >= totalExercises - 1;

  Future<void> loadSession(String id) async {
    _currentSession = await _repository.getSession(id);
    _currentExerciseIndex = 0;
    _isCompleted = false;
    notifyListeners();
  }

  void nextExercise() {
    if (_currentExerciseIndex < totalExercises - 1) {
      _currentExerciseIndex++;
      notifyListeners();
    }
  }

  Future<void> completeSession() async {
    if (_currentSession == null) return;
    await _repository.completeSession(_currentSession!.id);
    _isCompleted = true;
    notifyListeners();
  }

  Future<void> submitFeedback(FeedbackRating rating) async {
    if (_currentSession == null) return;
    await _repository.submitFeedback(_currentSession!.id, rating);
    notifyListeners();
  }

  void reset() {
    _currentSession = null;
    _currentExerciseIndex = 0;
    _isCompleted = false;
    notifyListeners();
  }
}
