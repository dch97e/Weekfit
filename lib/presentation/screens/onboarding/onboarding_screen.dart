import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:fitai/l10n/generated/app_localizations.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/responsive/responsive_layout.dart';
import '../../../domain/models/profile.dart';
import '../../providers/onboarding_provider.dart';
import '../../providers/plan_provider.dart';
import '../../widgets/wf_button.dart';
import '../../widgets/wf_step_dots.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => OnboardingProvider(),
      child: const _OnboardingBody(),
    );
  }
}

class _OnboardingBody extends StatelessWidget {
  const _OnboardingBody();

  @override
  Widget build(BuildContext context) {
    final l = S.of(context)!;
    final provider = context.watch<OnboardingProvider>();

    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: SafeArea(
        child: ContentConstraint(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.screenPadding,
              12,
              AppSpacing.screenPadding,
              24,
            ),
            child: Column(
              children: [
                // Header
                Row(
                  children: [
                    GestureDetector(
                      onTap: provider.currentStep > 0
                          ? provider.previousStep
                          : null,
                      child: Opacity(
                        opacity: provider.currentStep > 0 ? 1.0 : 0.3,
                        child: const Icon(Icons.chevron_left, size: 24),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      l.onboardingStepOf(
                        provider.currentStep + 1,
                        provider.totalSteps,
                      ),
                      style: AppTypography.overline,
                    ),
                    const Spacer(),
                    const SizedBox(width: 24),
                  ],
                ),
                const SizedBox(height: 10),
                WfStepDots(
                  count: provider.totalSteps,
                  current: provider.currentStep,
                ),
                const SizedBox(height: 24),

                // Question
                Expanded(
                  child: _StepContent(step: provider.currentStep, l: l),
                ),

                // CTA
                WfButton(
                  label: provider.isLastStep
                      ? l.onboardingCreatePlan
                      : l.onboardingContinue,
                  onPressed: provider.canContinue
                      ? () => _onContinue(context, provider)
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onContinue(BuildContext context, OnboardingProvider provider) {
    if (provider.isLastStep) {
      final profile = provider.buildProfile();
      context.read<PlanProvider>().generatePlan(profile);
      context.go('/loading');
    } else {
      provider.nextStep();
    }
  }
}

class _StepContent extends StatelessWidget {
  final int step;
  final S l;

  const _StepContent({required this.step, required this.l});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<OnboardingProvider>();

    switch (step) {
      case 0:
        return _GoalStep(l: l, provider: provider);
      case 1:
        return _DaysStep(l: l, provider: provider);
      case 2:
        return _LevelStep(l: l, provider: provider);
      case 3:
        return _EquipmentStep(l: l, provider: provider);
      case 4:
        return _TimeStep(l: l, provider: provider);
      default:
        return const SizedBox.shrink();
    }
  }
}

class _GoalStep extends StatelessWidget {
  final S l;
  final OnboardingProvider provider;
  const _GoalStep({required this.l, required this.provider});

  @override
  Widget build(BuildContext context) {
    final options = [
      (FitnessGoal.getFit, l.onboardingGoalFit),
      (FitnessGoal.strength, l.onboardingGoalStrength),
      (FitnessGoal.loseWeight, l.onboardingGoalWeight),
      (FitnessGoal.energy, l.onboardingGoalEnergy),
    ];
    return _ListQuestion(
      title: l.onboardingGoalTitle,
      subtitle: l.onboardingGoalSub,
      options: options.map((o) => o.$2).toList(),
      selected: provider.goal != null
          ? options.indexWhere((o) => o.$1 == provider.goal)
          : -1,
      onSelect: (i) => provider.setGoal(options[i].$1),
    );
  }
}

class _DaysStep extends StatelessWidget {
  final S l;
  final OnboardingProvider provider;
  const _DaysStep({required this.l, required this.provider});

  @override
  Widget build(BuildContext context) {
    final days = [2, 3, 4, 5, 6];
    return _PillQuestion(
      title: l.onboardingDaysTitle,
      subtitle: l.onboardingDaysSub,
      options: days.map((d) => '$d').toList(),
      selected: provider.daysPerWeek != null
          ? days.indexOf(provider.daysPerWeek!)
          : -1,
      onSelect: (i) => provider.setDaysPerWeek(days[i]),
    );
  }
}

class _LevelStep extends StatelessWidget {
  final S l;
  final OnboardingProvider provider;
  const _LevelStep({required this.l, required this.provider});

  @override
  Widget build(BuildContext context) {
    final options = [
      (FitnessLevel.beginner, l.onboardingLevelBeginner),
      (FitnessLevel.intermediate, l.onboardingLevelIntermediate),
      (FitnessLevel.advanced, l.onboardingLevelAdvanced),
    ];
    return _ListQuestion(
      title: l.onboardingLevelTitle,
      subtitle: l.onboardingLevelSub,
      options: options.map((o) => o.$2).toList(),
      selected: provider.level != null
          ? options.indexWhere((o) => o.$1 == provider.level)
          : -1,
      onSelect: (i) => provider.setLevel(options[i].$1),
    );
  }
}

class _EquipmentStep extends StatelessWidget {
  final S l;
  final OnboardingProvider provider;
  const _EquipmentStep({required this.l, required this.provider});

  @override
  Widget build(BuildContext context) {
    final options = [
      (Equipment.bodyweight, l.onboardingEquipmentBodyweight),
      (Equipment.dumbbells, l.onboardingEquipmentDumbbells),
      (Equipment.fullGym, l.onboardingEquipmentGym),
    ];
    return _ListQuestion(
      title: l.onboardingEquipmentTitle,
      subtitle: l.onboardingEquipmentSub,
      options: options.map((o) => o.$2).toList(),
      selected: provider.equipment != null
          ? options.indexWhere((o) => o.$1 == provider.equipment)
          : -1,
      onSelect: (i) => provider.setEquipment(options[i].$1),
    );
  }
}

class _TimeStep extends StatelessWidget {
  final S l;
  final OnboardingProvider provider;
  const _TimeStep({required this.l, required this.provider});

  @override
  Widget build(BuildContext context) {
    final minutes = [20, 30, 45, 60];
    return _PillQuestion(
      title: l.onboardingTimeTitle,
      subtitle: l.onboardingTimeSub,
      options: minutes.map((m) => '$m min').toList(),
      selected: provider.minutesPerSession != null
          ? minutes.indexOf(provider.minutesPerSession!)
          : -1,
      onSelect: (i) => provider.setMinutesPerSession(minutes[i]),
    );
  }
}

// Shared list-style question
class _ListQuestion extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<String> options;
  final int selected;
  final ValueChanged<int> onSelect;

  const _ListQuestion({
    required this.title,
    required this.subtitle,
    required this.options,
    required this.selected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTypography.h1),
        const SizedBox(height: 8),
        Text(subtitle, style: AppTypography.body),
        const SizedBox(height: 28),
        Expanded(
          child: ListView.separated(
            itemCount: options.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (_, i) {
              final isSel = i == selected;
              return GestureDetector(
                onTap: () => onSelect(i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 140),
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: isSel ? AppColors.lime50 : AppColors.surface,
                    border: Border.all(
                      color: isSel ? AppColors.ink900 : AppColors.ink200,
                      width: 1.5,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          options[i],
                          style: AppTypography.bodyMedium.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.ink900,
                          ),
                        ),
                      ),
                      if (isSel)
                        const Icon(Icons.check, size: 20, color: AppColors.ink900),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// Shared pill-style question
class _PillQuestion extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<String> options;
  final int selected;
  final ValueChanged<int> onSelect;

  const _PillQuestion({
    required this.title,
    required this.subtitle,
    required this.options,
    required this.selected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTypography.h1),
        const SizedBox(height: 8),
        Text(subtitle, style: AppTypography.body),
        const SizedBox(height: 28),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: List.generate(options.length, (i) {
            final isSel = i == selected;
            return GestureDetector(
              onTap: () => onSelect(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 140),
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                decoration: BoxDecoration(
                  color: isSel ? AppColors.ink900 : AppColors.surface,
                  border: Border.all(
                    color: isSel ? AppColors.ink900 : AppColors.ink200,
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  options[i],
                  style: AppTypography.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                    color: isSel ? Colors.white : AppColors.ink700,
                  ),
                ),
              ),
            );
          }),
        ),
        const Spacer(),
      ],
    );
  }
}
