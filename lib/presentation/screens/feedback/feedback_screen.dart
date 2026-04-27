import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:fitai/l10n/generated/app_localizations.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/responsive/responsive_layout.dart';
import '../../../domain/models/session_feedback.dart';
import '../../providers/session_provider.dart';
import '../../widgets/wf_button.dart';

class FeedbackScreen extends StatefulWidget {
  final String sessionId;
  const FeedbackScreen({super.key, required this.sessionId});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  FeedbackRating? _choice;

  @override
  Widget build(BuildContext context) {
    final l = S.of(context)!;
    final session = context.watch<SessionProvider>().currentSession;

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
                Align(
                  alignment: Alignment.centerLeft,
                  child: GestureDetector(
                    onTap: () => context.go('/home'),
                    child: const Padding(
                      padding: EdgeInsets.all(8),
                      child: Icon(Icons.close, size: 24, color: AppColors.ink900),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Celebratory check
                Container(
                  width: 84,
                  height: 84,
                  decoration: BoxDecoration(
                    color: AppColors.lime400,
                    shape: BoxShape.circle,
                    boxShadow: AppShadows.shadowAccent,
                  ),
                  child: const Icon(Icons.check, size: 44, color: AppColors.ink900),
                ),
                const SizedBox(height: 16),
                Text(l.feedbackDone, style: AppTypography.h1),
                const SizedBox(height: 6),
                Text(
                  l.feedbackDuration(session?.durationMinutes ?? 35),
                  style: AppTypography.body,
                ),
                const SizedBox(height: 36),

                // Question
                Align(
                  alignment: Alignment.centerLeft,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l.feedbackTitle, style: AppTypography.h3),
                      const SizedBox(height: 4),
                      Text(l.feedbackSub, style: AppTypography.small),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Options
                Row(
                  children: [
                    _FeedbackOption(
                      emoji: '😌',
                      label: l.feedbackEasy,
                      sub: l.feedbackEasySub,
                      isSelected: _choice == FeedbackRating.easy,
                      onTap: () => setState(() => _choice = FeedbackRating.easy),
                    ),
                    const SizedBox(width: 10),
                    _FeedbackOption(
                      emoji: '💪',
                      label: l.feedbackRight,
                      sub: l.feedbackRightSub,
                      isSelected: _choice == FeedbackRating.right,
                      onTap: () => setState(() => _choice = FeedbackRating.right),
                    ),
                    const SizedBox(width: 10),
                    _FeedbackOption(
                      emoji: '🥵',
                      label: l.feedbackHard,
                      sub: l.feedbackHardSub,
                      isSelected: _choice == FeedbackRating.hard,
                      onTap: () => setState(() => _choice = FeedbackRating.hard),
                    ),
                  ],
                ),

                const Spacer(),

                WfButton(
                  label: l.feedbackSubmit,
                  onPressed: _choice != null
                      ? () async {
                          await context
                              .read<SessionProvider>()
                              .submitFeedback(_choice!);
                          if (context.mounted) context.go('/home');
                        }
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FeedbackOption extends StatelessWidget {
  final String emoji;
  final String label;
  final String sub;
  final bool isSelected;
  final VoidCallback onTap;

  const _FeedbackOption({
    required this.emoji,
    required this.label,
    required this.sub,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 140),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 18),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.lime400 : AppColors.surface,
            border: Border.all(
              color: isSelected ? AppColors.ink900 : AppColors.ink200,
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 32)),
              const SizedBox(height: 6),
              Text(
                label,
                style: AppTypography.caption.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink900,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                sub,
                style: AppTypography.overline.copyWith(fontSize: 11),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
