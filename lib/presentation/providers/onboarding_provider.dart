import 'package:flutter/foundation.dart';

import '../../domain/models/profile.dart';

class OnboardingProvider extends ChangeNotifier {
  int _currentStep = 0;
  FitnessGoal? _goal;
  int? _daysPerWeek;
  FitnessLevel? _level;
  Equipment? _equipment;
  int? _minutesPerSession;

  int get currentStep => _currentStep;
  int get totalSteps => 5;
  FitnessGoal? get goal => _goal;
  int? get daysPerWeek => _daysPerWeek;
  FitnessLevel? get level => _level;
  Equipment? get equipment => _equipment;
  int? get minutesPerSession => _minutesPerSession;

  bool get canContinue {
    switch (_currentStep) {
      case 0:
        return _goal != null;
      case 1:
        return _daysPerWeek != null;
      case 2:
        return _level != null;
      case 3:
        return _equipment != null;
      case 4:
        return _minutesPerSession != null;
      default:
        return false;
    }
  }

  bool get isLastStep => _currentStep == totalSteps - 1;

  void setGoal(FitnessGoal value) {
    _goal = value;
    notifyListeners();
  }

  void setDaysPerWeek(int value) {
    _daysPerWeek = value;
    notifyListeners();
  }

  void setLevel(FitnessLevel value) {
    _level = value;
    notifyListeners();
  }

  void setEquipment(Equipment value) {
    _equipment = value;
    notifyListeners();
  }

  void setMinutesPerSession(int value) {
    _minutesPerSession = value;
    notifyListeners();
  }

  void nextStep() {
    if (_currentStep < totalSteps - 1) {
      _currentStep++;
      notifyListeners();
    }
  }

  void previousStep() {
    if (_currentStep > 0) {
      _currentStep--;
      notifyListeners();
    }
  }

  Profile buildProfile() {
    return Profile(
      goal: _goal!,
      daysPerWeek: _daysPerWeek!,
      level: _level!,
      equipment: _equipment!,
      minutesPerSession: _minutesPerSession!,
    );
  }

  void reset() {
    _currentStep = 0;
    _goal = null;
    _daysPerWeek = null;
    _level = null;
    _equipment = null;
    _minutesPerSession = null;
    notifyListeners();
  }
}
