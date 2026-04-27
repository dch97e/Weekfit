import 'package:flutter/foundation.dart';

import '../../domain/models/profile.dart';
import '../../domain/models/weekly_plan.dart';
import '../../domain/repositories/plan_repository.dart';

class PlanProvider extends ChangeNotifier {
  final PlanRepository _repository;

  PlanProvider(this._repository);

  WeeklyPlan? _currentPlan;
  bool _isGenerating = false;

  WeeklyPlan? get currentPlan => _currentPlan;
  bool get isGenerating => _isGenerating;
  bool get hasPlan => _currentPlan != null;

  Future<void> generatePlan(Profile profile) async {
    _isGenerating = true;
    notifyListeners();

    _currentPlan = await _repository.generatePlan(profile);

    _isGenerating = false;
    notifyListeners();
  }

  Future<void> loadCurrentPlan() async {
    _currentPlan = await _repository.getCurrentPlan();
    notifyListeners();
  }
}
