import 'package:fitai/core/error/failures.dart';
import 'package:fitai/core/router/routes.dart';
import 'package:fitai/core/theme/app_colors.dart';
import 'package:fitai/core/theme/app_text_styles.dart';
import 'package:fitai/features/plan/presentation/providers/active_session_provider.dart';
import 'package:fitai/features/plan/presentation/providers/plan_provider.dart';
import 'package:fitai/features/plan/presentation/widgets/exercise_row.dart';
import 'package:fitai/shared/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ActiveSessionScreen extends ConsumerWidget {
  const ActiveSessionScreen({required this.sessionId, super.key});

  final String sessionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final planAsync = ref.watch(activePlanProvider);
    final exercises = ref.watch(activeSessionExercisesProvider(sessionId));
    final notifier =
        ref.read(activeSessionExercisesProvider(sessionId).notifier);

    final session = planAsync.valueOrNull?.sessions
        .where((s) => s.id == sessionId)
        .firstOrNull;

    final completed = exercises.where((e) => e.completado).length;
    final total = exercises.length;
    final progress = total == 0 ? 0.0 : completed / total;
    final allDone = total > 0 && completed == total;

    Future<void> finish() async {
      final shouldFinish = allDone ||
          (await showAdaptiveDialog<bool>(
                context: context,
                builder: (ctx) => AlertDialog.adaptive(
                  title: const Text('¿Finalizar sesión?'),
                  content: const Text('Aún tienes ejercicios sin completar.'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(ctx).pop(false),
                      child: const Text('Seguir entrenando'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.of(ctx).pop(true),
                      child: const Text('Finalizar'),
                    ),
                  ],
                ),
              ) ??
              false);

      if (!shouldFinish || !context.mounted) return;

      try {
        await ref
            .read(activePlanProvider.notifier)
            .completeSession(sessionId);
      } on Failure catch (failure) {
        if (!context.mounted) return;
        final messenger = ScaffoldMessenger.of(context);
        messenger.showSnackBar(
          SnackBar(
            content: Text(failure.message),
            duration: const Duration(seconds: 8),
            action: SnackBarAction(
              label: 'Cerrar',
              onPressed: messenger.hideCurrentSnackBar,
            ),
          ),
        );
        return;
      }
      if (!context.mounted) return;
      FeedbackRoute(sessionId: sessionId).go(context);
    }

    final colors = AppColors.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          session?.nombre ?? 'Sesión',
          style: AppTextStyles.titleLarge(colors),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                '$completed / $total',
                style: AppTextStyles.labelLarge(colors)
                    .copyWith(color: colors.textSecondary),
              ),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: Semantics(
            label: 'Progreso de la sesión',
            value: '$completed de $total ejercicios completados',
            child: ExcludeSemantics(
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 4,
                backgroundColor: colors.surfaceVariant,
                valueColor: AlwaysStoppedAnimation<Color>(colors.sparkInk),
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: ListView.separated(
                  itemCount: exercises.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, i) {
                    final e = exercises[i];
                    return ExerciseRow(
                      exercise: e,
                      onTap: () => notifier.toggle(e.id),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              PrimaryButton(label: 'Finalizar sesión', onPressed: finish),
            ],
          ),
        ),
      ),
    );
  }
}
