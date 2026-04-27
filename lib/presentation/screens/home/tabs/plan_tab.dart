import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:fitai/l10n/generated/app_localizations.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../domain/models/weekly_plan.dart';
import '../../../../domain/models/workout_session.dart';
import '../../../providers/plan_provider.dart';
import '../../../widgets/wf_session_card.dart';
import '../../../widgets/wf_top_bar.dart';

class PlanTab extends StatelessWidget {
  const PlanTab({super.key});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context)!;
    final plan = context.watch<PlanProvider>().currentPlan;

    if (plan == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return ContentConstraint(
      child: Column(
        children: [
          WfTopBar(
            title: l.homeTitle,
            action: _StreakBadge(count: 3),
          ),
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
                const SizedBox(height: 18),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(l.homeSessions, style: AppTypography.h3),
                    Text(
                      _dateRange(plan.startDate, plan.endDate),
                      style: AppTypography.caption,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ...plan.sessions.map((session) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: SessionRow(
                        session: session,
                        l: l,
                        onTap: session.isRestDay
                            ? null
                            : () => context.go('/session/${session.id}'),
                      ),
                    )),
                const SizedBox(height: 8),
                Text(
                  l.homeAiNote,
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

  String _dateRange(DateTime start, DateTime end) {
    return '${start.day} – ${end.day} ${_monthName(start.month)}';
  }

  String _monthName(int month) {
    const months = [
      '', 'ene', 'feb', 'mar', 'abr', 'may', 'jun',
      'jul', 'ago', 'sep', 'oct', 'nov', 'dic',
    ];
    return months[month];
  }
}

class _StreakBadge extends StatelessWidget {
  final int count;
  const _StreakBadge({required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.orange500,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('🔥', style: TextStyle(fontSize: 13)),
          const SizedBox(width: 4),
          Text(
            '$count',
            style: AppTypography.caption.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class HeroProgressCard extends StatelessWidget {
  final WeeklyPlan plan;
  final S l;
  const HeroProgressCard({super.key, required this.plan, required this.l});

  @override
  Widget build(BuildContext context) {
    final sessions = plan.sessions;
    final dayStates = sessions.map((s) => s.state).toList();
    final pct = (plan.progressPercent * 100).round();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.ink900,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l.homeWeekLabel(plan.weekNumber),
                    style: AppTypography.overline
                        .copyWith(color: Colors.white.withValues(alpha: 0.6)),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l.homeProgressLabel(
                      plan.completedCount,
                      plan.totalTrainingDays,
                    ),
                    style: AppTypography.h1.copyWith(
                      color: Colors.white,
                      fontSize: 26,
                    ),
                  ),
                ],
              ),
              Text(
                '$pct%',
                style: AppTypography.h1.copyWith(
                  color: AppColors.lime400,
                  fontSize: 36,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: List.generate(7, (i) {
              final state = dayStates[i];
              return Expanded(
                child: Container(
                  height: 8,
                  margin: EdgeInsets.only(right: i < 6 ? 6 : 0),
                  decoration: BoxDecoration(
                    color: state == SessionState.done
                        ? AppColors.lime400
                        : state == SessionState.today
                            ? Colors.white
                            : Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 6),
          Row(
            children: ['L', 'M', 'X', 'J', 'V', 'S', 'D']
                .asMap()
                .entries
                .map((e) => Expanded(
                      child: Text(
                        e.value,
                        textAlign: TextAlign.center,
                        style: AppTypography.overline.copyWith(
                          fontSize: 10,
                          color: dayStates[e.key] == SessionState.today
                              ? Colors.white
                              : Colors.white.withValues(alpha: 0.5),
                        ),
                      ),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }
}

class SessionRow extends StatelessWidget {
  final WorkoutSession session;
  final S l;
  final VoidCallback? onTap;

  const SessionRow({
    super.key,
    required this.session,
    required this.l,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final dayNames = ['Lun', 'Mar', 'Mié', 'Jue', 'Vie', 'Sáb', 'Dom'];
    final dayName = dayNames[session.date.weekday - 1];

    return Row(
      children: [
        SizedBox(
          width: 40,
          child: Column(
            children: [
              Text(
                dayName,
                style: AppTypography.overline.copyWith(fontSize: 10),
              ),
              Text(
                '${session.date.day}',
                style: AppTypography.h3.copyWith(
                  color: session.isToday ? AppColors.ink900 : AppColors.ink700,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: WfSessionCard(session: session, onTap: onTap),
        ),
      ],
    );
  }
}
