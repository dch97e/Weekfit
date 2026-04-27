import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:fitai/l10n/generated/app_localizations.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/responsive/responsive_layout.dart';
import '../../providers/plan_provider.dart';
import '../../widgets/wf_button.dart';
import '../../widgets/wf_chip.dart';
import '../../widgets/wf_top_bar.dart';

class SessionDetailScreen extends StatelessWidget {
  final String sessionId;
  const SessionDetailScreen({super.key, required this.sessionId});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context)!;
    final plan = context.watch<PlanProvider>().currentPlan;
    if (plan == null) return const SizedBox.shrink();

    final session = plan.sessions.firstWhere((s) => s.id == sessionId);

    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: SafeArea(
        child: ContentConstraint(
          child: Column(
            children: [
              WfTopBar(
                title: '',
                onBack: () => context.go('/home'),
                action: const Icon(Icons.more_horiz, color: AppColors.ink900),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.screenPadding,
                  ),
                  children: [
                    // Chips
                    Wrap(
                      spacing: 8,
                      children: [
                        if (session.isToday)
                          WfChip(label: l.chipToday, variant: WfChipVariant.today),
                        WfChip(label: session.level, variant: WfChipVariant.outline),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(session.title, style: AppTypography.display.copyWith(fontSize: 32)),
                    const SizedBox(height: 12),
                    // Meta row
                    Row(
                      children: [
                        _MetaItem(icon: Icons.timer_outlined, text: l.sessionMinutes(session.durationMinutes)),
                        const SizedBox(width: 20),
                        _MetaItem(icon: Icons.fitness_center, text: session.equipment),
                        const SizedBox(width: 20),
                        _MetaItem(icon: Icons.local_fire_department_outlined, text: '~${session.estimatedCalories} kcal'),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Coach note
                    if (session.coachNote != null) ...[
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.lime50,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              decoration: const BoxDecoration(
                                color: AppColors.ink900,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.auto_awesome, size: 16, color: AppColors.lime400),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                session.coachNote!,
                                style: AppTypography.small.copyWith(
                                  color: AppColors.ink900,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],

                    // Exercises
                    Text(l.sessionExercises, style: AppTypography.h3),
                    const SizedBox(height: 12),
                    ...session.exercises.asMap().entries.map((entry) {
                      final i = entry.key;
                      final ex = entry.value;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: const [
                              BoxShadow(
                                offset: Offset(0, 1),
                                blurRadius: 2,
                                color: Color(0x0A0E1014),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 28,
                                height: 28,
                                decoration: BoxDecoration(
                                  color: AppColors.ink100,
                                  shape: BoxShape.circle,
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  '${i + 1}',
                                  style: AppTypography.caption.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.ink700,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      ex.name,
                                      style: AppTypography.bodyMedium.copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.ink900,
                                        fontSize: 15,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      '${l.sessionSets('${ex.sets}', ex.reps)} · ${l.sessionRest(ex.restDuration)}',
                                      style: AppTypography.caption,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                    const SizedBox(height: 80),
                  ],
                ),
              ),
              // Sticky CTA
              Container(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.canvas.withValues(alpha: 0.0),
                      AppColors.canvas,
                    ],
                    stops: const [0.0, 0.3],
                  ),
                ),
                child: WfButton(
                  label: l.sessionStart,
                  icon: Icons.play_arrow,
                  onPressed: () => context.go('/session/$sessionId/progress'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MetaItem extends StatelessWidget {
  final IconData icon;
  final String text;
  const _MetaItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: AppColors.ink700),
        const SizedBox(width: 6),
        Text(text, style: AppTypography.small.copyWith(color: AppColors.ink700, fontWeight: FontWeight.w500)),
      ],
    );
  }
}
