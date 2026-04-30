import 'package:fitai/core/error/failures.dart';
import 'package:fitai/core/router/routes.dart';
import 'package:fitai/core/theme/app_colors.dart';
import 'package:fitai/core/theme/app_text_styles.dart';
import 'package:fitai/features/auth/presentation/providers/auth_provider.dart';
import 'package:fitai/features/plan/domain/entities/weekly_plan.dart';
import 'package:fitai/features/plan/presentation/providers/plan_provider.dart';
import 'package:fitai/features/plan/presentation/widgets/session_card.dart';
import 'package:fitai/features/plan/presentation/widgets/weekly_progress_bar.dart';
import 'package:fitai/shared/widgets/primary_button.dart';
import 'package:fitai/shared/widgets/theme_toggle_button.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider).valueOrNull;
    final planAsync = ref.watch(activePlanProvider);
    final colors = AppColors.of(context);

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 24,
        title: Text(
          '¡Hola, ${user?.nombre ?? 'Carlos'}!',
          style: AppTextStyles.headlineMedium(colors),
        ),
        actions: [
          const ThemeToggleButton(),
          Padding(
            padding: const EdgeInsets.only(right: 24, left: 8),
            child: Center(child: _WeekBadge(planAsync.valueOrNull)),
          ),
        ],
      ),
      body: SafeArea(
        child: planAsync.when(
          loading: () => Center(
            child: CircularProgressIndicator(color: colors.sparkInk),
          ),
          error: (error, _) => _ErrorView(
            message: error is Failure ? error.message : 'Error inesperado',
            onRetry: () => ref.invalidate(activePlanProvider),
          ),
          data: (plan) => _PlanContent(plan: plan),
        ),
      ),
    );
  }
}

class _WeekBadge extends StatelessWidget {
  const _WeekBadge(this.plan);
  final WeeklyPlan? plan;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final n = plan?.semanaNumero ?? 1;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: colors.sparkMuted,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        'Semana $n',
        style: AppTextStyles.labelLarge(colors),
      ),
    );
  }
}

class _PlanContent extends StatelessWidget {
  const _PlanContent({required this.plan});
  final WeeklyPlan plan;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          WeeklyProgressBar(
            completadas: plan.completadas,
            total: plan.total,
          ),
          const SizedBox(height: 24),
          Semantics(
            header: true,
            child: Text('Tus sesiones', style: AppTextStyles.titleLarge(colors)),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.separated(
              itemCount: plan.sessions.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, i) {
                final session = plan.sessions[i];
                return SessionCard(
                  session: session,
                  onTap: () =>
                      SessionDetailRoute(sessionId: session.id).push<void>(
                    context,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry});
  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              message,
              style: AppTextStyles.bodyLarge(colors),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            PrimaryButton(label: 'Reintentar', onPressed: onRetry),
          ],
        ),
      ),
    );
  }
}
