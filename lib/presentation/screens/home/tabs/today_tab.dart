import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:fitai/l10n/generated/app_localizations.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../domain/models/workout_session.dart';
import '../../../providers/plan_provider.dart';
import '../../../widgets/wf_button.dart';
import '../../../widgets/wf_session_card.dart';
import '../../../widgets/wf_top_bar.dart';

class TodayTab extends StatelessWidget {
  const TodayTab({super.key});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context)!;
    final plan = context.watch<PlanProvider>().currentPlan;

    if (plan == null) {
      return const Center(child: CircularProgressIndicator());
    }

    final todaySession = plan.sessions.cast<WorkoutSession?>().firstWhere(
          (s) => s!.state == SessionState.today,
          orElse: () => null,
        );

    // Check if all training sessions are done
    final allDone = plan.completedCount == plan.totalTrainingDays;

    return ContentConstraint(
      child: Column(
        children: [
          WfTopBar(title: l.todayTitle),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screenPadding,
              ),
              child: todaySession != null
                  ? _TodaySessionContent(session: todaySession, l: l)
                  : allDone
                      ? _AllDoneContent(l: l)
                      : _RestDayContent(l: l),
            ),
          ),
        ],
      ),
    );
  }
}

class _TodaySessionContent extends StatelessWidget {
  final WorkoutSession session;
  final S l;
  const _TodaySessionContent({required this.session, required this.l});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(session.emoji, style: const TextStyle(fontSize: 48)),
        const SizedBox(height: 16),
        Text(l.todayReadyTitle, style: AppTypography.h2),
        const SizedBox(height: 4),
        Text(l.todayReadySubtitle, style: AppTypography.body),
        const SizedBox(height: 24),
        WfSessionCard(session: session),
        const SizedBox(height: 24),
        WfButton(
          label: l.sessionStart,
          onPressed: () => context.go('/session/${session.id}'),
        ),
      ],
    );
  }
}

class _RestDayContent extends StatelessWidget {
  final S l;
  const _RestDayContent({required this.l});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('😴', style: TextStyle(fontSize: 56)),
        const SizedBox(height: 16),
        Text(l.todayRestTitle, style: AppTypography.h2),
        const SizedBox(height: 8),
        Text(
          l.todayRestSubtitle,
          style: AppTypography.body.copyWith(color: AppColors.ink500),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _AllDoneContent extends StatelessWidget {
  final S l;
  const _AllDoneContent({required this.l});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('🎉', style: TextStyle(fontSize: 56)),
        const SizedBox(height: 16),
        Text(l.todayAllDoneTitle, style: AppTypography.h2),
        const SizedBox(height: 8),
        Text(
          l.todayAllDoneSubtitle,
          style: AppTypography.body.copyWith(color: AppColors.ink500),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
