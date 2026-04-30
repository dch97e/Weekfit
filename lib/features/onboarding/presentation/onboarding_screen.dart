import 'package:fitai/core/router/routes.dart';
import 'package:fitai/core/theme/app_colors.dart';
import 'package:fitai/core/theme/app_text_styles.dart';
import 'package:fitai/features/onboarding/domain/entities/user_profile.dart';
import 'package:fitai/features/onboarding/presentation/providers/onboarding_provider.dart';
import 'package:fitai/features/onboarding/presentation/widgets/onboarding_option.dart';
import 'package:fitai/features/onboarding/presentation/widgets/step_indicator.dart';
import 'package:fitai/shared/widgets/app_text_field.dart';
import 'package:fitai/shared/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

const _totalSteps = 5;

class OnboardingScreen extends HookConsumerWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = usePageController();
    final currentStep = useState(0);
    final draft = ref.watch(onboardingNotifierProvider);
    final notifier = ref.read(onboardingNotifierProvider.notifier);

    final isStepValid = switch (currentStep.value) {
      0 => draft.nivel != null,
      1 => draft.objetivo != null,
      2 => draft.diasPorSemana != null,
      3 => draft.duracionSesion != null,
      4 => draft.equipamiento != null,
      _ => false,
    };

    Future<void> onNext() async {
      if (currentStep.value < _totalSteps - 1) {
        await controller.nextPage(
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeInOut,
        );
      } else {
        await notifier.save();
        if (context.mounted) const GeneratingRoute().go(context);
      }
    }

    Future<void> onBack() async {
      if (currentStep.value == 0) {
        await Navigator.of(context).maybePop();
        return;
      }
      await controller.previousPage(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeInOut,
      );
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Atrás',
          onPressed: onBack,
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              StepIndicator(
                currentStep: currentStep.value,
                totalSteps: _totalSteps,
              ),
              const SizedBox(height: 24),
              Expanded(
                child: PageView(
                  controller: controller,
                  physics: const NeverScrollableScrollPhysics(),
                  onPageChanged: (i) => currentStep.value = i,
                  children: const [
                    _NivelStep(),
                    _ObjetivoStep(),
                    _DiasStep(),
                    _DuracionStep(),
                    _EquipamientoStep(),
                  ],
                ),
              ),
              PrimaryButton(
                label: currentStep.value == _totalSteps - 1
                    ? 'Crear plan'
                    : 'Siguiente',
                onPressed: isStepValid ? onNext : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StepLayout extends StatelessWidget {
  const _StepLayout({
    required this.title,
    required this.children,
    this.subtitle,
  });

  final String title;
  final String? subtitle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(title, style: AppTextStyles.headlineMedium(colors)),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 8),
            Text(
              subtitle!,
              style: AppTextStyles.bodyMedium(colors)
                  .copyWith(color: colors.textSecondary),
            ),
          ],
          const SizedBox(height: 24),
          for (final child in children) ...[
            child,
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}

class _NivelStep extends ConsumerWidget {
  const _NivelStep();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(
      onboardingNotifierProvider.select((d) => d.nivel),
    );
    final notifier = ref.read(onboardingNotifierProvider.notifier);
    return _StepLayout(
      title: '¿Cuál es tu nivel?',
      children: [
        for (final n in Nivel.values)
          OnboardingOption(
            label: switch (n) {
              Nivel.principiante => 'Principiante',
              Nivel.intermedio => 'Intermedio',
            },
            selected: selected == n,
            onTap: () => notifier.setNivel(n),
          ),
      ],
    );
  }
}

class _ObjetivoStep extends ConsumerWidget {
  const _ObjetivoStep();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(
      onboardingNotifierProvider.select((d) => d.objetivo),
    );
    final notifier = ref.read(onboardingNotifierProvider.notifier);
    return _StepLayout(
      title: '¿Cuál es tu objetivo?',
      children: [
        for (final o in Objetivo.values)
          OnboardingOption(
            label: switch (o) {
              Objetivo.perderGrasa => 'Perder grasa',
              Objetivo.ganarMusculo => 'Ganar músculo',
              Objetivo.mantenerse => 'Mantenerme en forma',
            },
            selected: selected == o,
            onTap: () => notifier.setObjetivo(o),
          ),
      ],
    );
  }
}

class _DiasStep extends ConsumerWidget {
  const _DiasStep();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(
      onboardingNotifierProvider.select((d) => d.diasPorSemana),
    );
    final notifier = ref.read(onboardingNotifierProvider.notifier);
    return _StepLayout(
      title: '¿Cuántos días puedes entrenar?',
      children: [
        for (final d in [2, 3, 4, 5])
          OnboardingOption(
            label: '$d días',
            selected: selected == d,
            onTap: () => notifier.setDiasPorSemana(d),
          ),
      ],
    );
  }
}

class _DuracionStep extends ConsumerWidget {
  const _DuracionStep();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(
      onboardingNotifierProvider.select((d) => d.duracionSesion),
    );
    final notifier = ref.read(onboardingNotifierProvider.notifier);
    return _StepLayout(
      title: '¿Cuánto dura cada sesión?',
      children: [
        for (final d in [30, 45, 60])
          OnboardingOption(
            label: '$d min',
            selected: selected == d,
            onTap: () => notifier.setDuracionSesion(d),
          ),
      ],
    );
  }
}

class _EquipamientoStep extends HookConsumerWidget {
  const _EquipamientoStep();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(onboardingNotifierProvider);
    final notifier = ref.read(onboardingNotifierProvider.notifier);
    final limitacionesCtrl =
        useTextEditingController(text: draft.limitaciones ?? '');

    return _StepLayout(
      title: '¿Qué equipamiento tienes?',
      subtitle: 'Cuéntanos también si hay algo que debamos evitar.',
      children: [
        for (final e in Equipamiento.values)
          OnboardingOption(
            label: switch (e) {
              Equipamiento.sinEquipo => 'Sin equipo',
              Equipamiento.mancuernas => 'Mancuernas',
              Equipamiento.gimnasio => 'Gimnasio',
            },
            selected: draft.equipamiento == e,
            onTap: () => notifier.setEquipamiento(e),
          ),
        const SizedBox(height: 12),
        AppTextField(
          label: 'Limitaciones (opcional)',
          hint: 'Lesiones, molestias, etc.',
          controller: limitacionesCtrl,
          maxLines: 3,
          minLines: 3,
          textInputAction: TextInputAction.newline,
          onChanged: notifier.setLimitaciones,
        ),
      ],
    );
  }
}
