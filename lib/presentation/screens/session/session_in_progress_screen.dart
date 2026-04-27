import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:fitai/l10n/generated/app_localizations.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/responsive/responsive_layout.dart';
import '../../providers/session_provider.dart';
import '../../widgets/wf_button.dart';

class SessionInProgressScreen extends StatefulWidget {
  final String sessionId;
  const SessionInProgressScreen({super.key, required this.sessionId});

  @override
  State<SessionInProgressScreen> createState() => _SessionInProgressScreenState();
}

class _SessionInProgressScreenState extends State<SessionInProgressScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SessionProvider>().loadSession(widget.sessionId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = S.of(context)!;
    final provider = context.watch<SessionProvider>();
    final session = provider.currentSession;

    if (session == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final exercises = session.exercises;
    final currentIndex = provider.currentExerciseIndex;
    final currentEx = exercises.isNotEmpty ? exercises[currentIndex] : null;

    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: SafeArea(
        child: ContentConstraint(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.screenPadding),
            child: Column(
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => context.go('/session/${widget.sessionId}'),
                      child: const Icon(Icons.close, size: 24, color: AppColors.ink900),
                    ),
                    Text(l.sessionInProgressTitle, style: AppTypography.h3),
                    const SizedBox(width: 24),
                  ],
                ),
                const SizedBox(height: 8),
                // Progress indicator
                Text(
                  l.sessionInProgressExOf(currentIndex + 1, exercises.length),
                  style: AppTypography.overline,
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: exercises.isEmpty
                      ? 0
                      : (currentIndex + 1) / exercises.length,
                  minHeight: 4,
                  backgroundColor: AppColors.ink100,
                  valueColor:
                      const AlwaysStoppedAnimation<Color>(AppColors.lime400),
                  borderRadius: BorderRadius.circular(999),
                ),
                const Spacer(),

                if (currentEx != null) ...[
                  // Exercise display
                  Text(
                    currentEx.name,
                    style: AppTypography.h1,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _StatBlock(
                        label: 'Sets',
                        value: '${currentEx.sets}',
                      ),
                      const SizedBox(width: 32),
                      _StatBlock(
                        label: 'Reps',
                        value: currentEx.reps,
                      ),
                      const SizedBox(width: 32),
                      _StatBlock(
                        label: l.sessionInProgressRest,
                        value: currentEx.restDuration,
                      ),
                    ],
                  ),
                ],

                const Spacer(),

                if (provider.isLastExercise)
                  WfButton(
                    label: l.sessionInProgressFinish,
                    onPressed: () async {
                      await provider.completeSession();
                      if (context.mounted) {
                        context.go('/session/${widget.sessionId}/feedback');
                      }
                    },
                  )
                else
                  WfButton(
                    label: l.sessionInProgressNext,
                    onPressed: provider.nextExercise,
                  ),
                const SizedBox(height: AppSpacing.space8),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StatBlock extends StatelessWidget {
  final String label;
  final String value;
  const _StatBlock({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: AppTypography.h1.copyWith(fontSize: 36),
        ),
        const SizedBox(height: 4),
        Text(label, style: AppTypography.caption),
      ],
    );
  }
}
