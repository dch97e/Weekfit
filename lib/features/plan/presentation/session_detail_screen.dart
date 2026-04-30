import 'package:fitai/core/error/failures.dart';
import 'package:fitai/core/router/routes.dart';
import 'package:fitai/core/theme/app_colors.dart';
import 'package:fitai/core/theme/app_text_styles.dart';
import 'package:fitai/features/plan/domain/entities/session.dart';
import 'package:fitai/features/plan/presentation/providers/plan_provider.dart';
import 'package:fitai/features/plan/presentation/widgets/exercise_row.dart';
import 'package:fitai/shared/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';

class SessionDetailScreen extends ConsumerWidget {
  const SessionDetailScreen({required this.sessionId, super.key});

  final String sessionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final planAsync = ref.watch(activePlanProvider);
    final colors = AppColors.of(context);

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: planAsync.when(
          loading: () => Center(
            child: CircularProgressIndicator(color: colors.sparkInk),
          ),
          error: (error, _) => Center(
            child: Text(
              error is Failure ? error.message : 'Error inesperado',
              style: AppTextStyles.bodyLarge(colors),
            ),
          ),
          data: (plan) {
            final session = plan.sessions.firstWhere(
              (s) => s.id == sessionId,
              orElse: () => throw StateError('Session not found'),
            );
            return _Body(session: session);
          },
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.session});
  final Session session;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(
              session.nombre,
              style: AppTextStyles.headlineMedium(colors),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _InfoChip(
                icon: LucideIcons.calendar,
                label: session.diaNombre,
              ),
              const SizedBox(width: 8),
              _InfoChip(
                icon: LucideIcons.clock,
                label: '${session.duracionEstimadaMin} min',
              ),
            ],
          ),
          const SizedBox(height: 24),
          Semantics(
            header: true,
            child: Text('Ejercicios', style: AppTextStyles.titleLarge(colors)),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.separated(
              itemCount: session.exercises.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, i) =>
                  ExerciseRow(exercise: session.exercises[i]),
            ),
          ),
          const SizedBox(height: 12),
          PrimaryButton(
            label: 'Empezar sesión',
            onPressed: () =>
                ActiveSessionRoute(sessionId: session.id).push<void>(context),
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: colors.surfaceVariant,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: colors.textSecondary),
          const SizedBox(width: 6),
          Text(label, style: AppTextStyles.labelLarge(colors)),
        ],
      ),
    );
  }
}
