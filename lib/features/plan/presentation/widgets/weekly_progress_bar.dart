import 'package:fitai/core/theme/app_colors.dart';
import 'package:fitai/core/theme/app_text_styles.dart';
import 'package:fitai/core/utils/animation_extensions.dart';
import 'package:flutter/material.dart';

class WeeklyProgressBar extends StatelessWidget {
  const WeeklyProgressBar({
    required this.completadas,
    required this.total,
    super.key,
  });

  final int completadas;
  final int total;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final progress = total == 0 ? 0.0 : completadas / total;
    return Semantics(
      label: 'Progreso semanal',
      value: '$completadas de $total sesiones, '
          '${(progress * 100).round()} por ciento',
      container: true,
      child: ExcludeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Progreso semanal',
                  style: AppTextStyles.labelLarge(colors),
                ),
                Text(
                  '$completadas / $total',
                  style: AppTextStyles.labelLarge(colors)
                      .copyWith(color: colors.textSecondary),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: progress),
                duration:
                    context.animatedDuration(const Duration(milliseconds: 400)),
                curve: Curves.easeOutCubic,
                builder: (context, value, _) => LinearProgressIndicator(
                  value: value,
                  minHeight: 8,
                  backgroundColor: colors.surfaceVariant,
                  valueColor:
                      AlwaysStoppedAnimation<Color>(colors.sparkInk),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
