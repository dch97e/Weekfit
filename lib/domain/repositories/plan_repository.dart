import '../models/profile.dart';
import '../models/weekly_plan.dart';

abstract class PlanRepository {
  Future<WeeklyPlan> generatePlan(Profile profile);
  Future<WeeklyPlan?> getCurrentPlan();
}
