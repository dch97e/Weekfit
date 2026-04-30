import 'package:fitai/core/theme/app_colors.dart';
import 'package:fitai/core/theme/app_text_styles.dart';
import 'package:fitai/features/plan/domain/entities/session_feedback.dart';
import 'package:flutter/material.dart';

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
    final selectedColor = switch (valoracion) {
      Valoracion.muyFacil => AppColors.feedbackEasy,
      Valoracion.justo => AppColors.sparkMuted,
      Valoracion.muyDificil => AppColors.feedbackHard,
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

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
      height: 72,
      decoration: BoxDecoration(
        color: selected ? selectedColor : AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: selected ? AppColors.sparkInk : AppColors.border,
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
                Text(label, style: AppTextStyles.bodyLarge),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
