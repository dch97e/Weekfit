import '../../domain/models/profile.dart';
import '../../domain/models/weekly_plan.dart';
import '../../domain/repositories/plan_repository.dart';
import '../mock_data.dart';

class MockPlanRepository implements PlanRepository {
  WeeklyPlan? _currentPlan;

  @override
  Future<WeeklyPlan> generatePlan(Profile profile) async {
    // Simulate AI generation delay
    await Future.delayed(const Duration(seconds: 4));
    _currentPlan = MockData.samplePlan;
    return _currentPlan!;
  }

  @override
  Future<WeeklyPlan?> getCurrentPlan() async {
    return _currentPlan;
  }
}
