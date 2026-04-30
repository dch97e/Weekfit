import 'package:fitai/core/theme/app_colors.dart';
import 'package:fitai/core/theme/app_text_styles.dart';
import 'package:fitai/core/utils/animation_extensions.dart';
import 'package:fitai/features/plan/domain/entities/session_feedback.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class FeedbackChip extends StatelessWidget {
  const FeedbackChip({
    required this.valoracion,
    required this.selected,
    this.onTap,
    super.key,
  });

  final Valoracion valoracion;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final selectedColor = switch (valoracion) {
      Valoracion.muyFacil => colors.feedbackEasy,
      Valoracion.justo => colors.sparkMuted,
      Valoracion.muyDificil => colors.feedbackHard,
    };
    final emoji = switch (valoracion) {
      Valoracion.muyFacil => '😌',
      Valoracion.justo => '💪',
      Valoracion.muyDificil => '🥵',
    };
    final label = switch (valoracion) {
      Valoracion.muyFacil => 'Muy fácil',
      Valoracion.justo => 'Justo',
      Valoracion.muyDificil => 'Muy difícil',
    };

    return Semantics(
      label: label,
      button: true,
      selected: selected,
      inMutuallyExclusiveGroup: true,
      excludeSemantics: true,
      child: AnimatedContainer(
        duration: context.animatedDuration(const Duration(milliseconds: 200)),
        curve: Curves.easeInOut,
        height: 72,
        decoration: BoxDecoration(
          color: selected ? selectedColor : colors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? colors.sparkInk : colors.borderStrong,
            width: selected ? 2 : 1,
          ),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Text(emoji, style: const TextStyle(fontSize: 28)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(label, style: AppTextStyles.bodyLarge(colors)),
                  ),
                  if (selected)
                    Icon(
                      LucideIcons.check,
                      size: 20,
                      color: colors.sparkInk,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
