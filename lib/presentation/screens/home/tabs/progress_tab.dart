import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fitai/l10n/generated/app_localizations.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../domain/models/workout_session.dart';
import '../../../providers/plan_provider.dart';
import '../../../widgets/wf_top_bar.dart';
import 'plan_tab.dart';

class ProgressTab extends StatelessWidget {
  const ProgressTab({super.key});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context)!;
    final plan = context.watch<PlanProvider>().currentPlan;

    if (plan == null) {
      return const Center(child: CircularProgressIndicator());
    }

    final completedSessions =
        plan.sessions.where((s) => s.state == SessionState.done).toList();
    final remainingCount = plan.totalTrainingDays - plan.completedCount;
    final totalMinutes =
        completedSessions.fold<int>(0, (sum, s) => sum + s.durationMinutes);
    final totalCalories =
        completedSessions.fold<int>(0, (sum, s) => sum + s.estimatedCalories);

    return ContentConstraint(
      child: Column(
        children: [
          WfTopBar(title: l.progressTitle),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenPadding,
                4,
                AppSpacing.screenPadding,
                100,
              ),
              children: [
                HeroProgressCard(plan: plan, l: l),
                const SizedBox(height: 24),
                Text(l.progressWeeklySummary, style: AppTypography.h3),
                const SizedBox(height: 12),
                _StatRow(
                  icon: Icons.check_circle_outline,
                  color: AppColors.lime500,
                  text: l.progressCompleted(plan.completedCount),
                ),
                const SizedBox(height: 8),
                _StatRow(
                  icon: Icons.schedule,
                  color: AppColors.orange500,
                  text: l.progressRemaining(remainingCount),
                ),
                const SizedBox(height: 8),
                _StatRow(
                  icon: Icons.timer_outlined,
                  color: AppColors.ink500,
                  text: l.progressMinutes(totalMinutes),
                ),
                const SizedBox(height: 8),
                _StatRow(
                  icon: Icons.local_fire_department_outlined,
                  color: AppColors.orange500,
                  text: l.progressCalories(totalCalories),
                ),
                const SizedBox(height: 24),
                Text(
                  l.progressKeepGoing,
                  style: AppTypography.caption,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String text;
  const _StatRow({required this.icon, required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: color),
        const SizedBox(width: 10),
        Text(text, style: AppTypography.body),
      ],
    );
  }
}
