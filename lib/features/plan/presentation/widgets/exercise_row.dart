import 'package:fitai/core/theme/app_colors.dart';
import 'package:fitai/core/theme/app_text_styles.dart';
import 'package:fitai/features/plan/domain/entities/exercise.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class ExerciseRow extends StatelessWidget {
  const ExerciseRow({required this.exercise, this.onTap, super.key});

  final Exercise exercise;
  final VoidCallback? onTap;

  String _semanticLabel() {
    final base = '${exercise.nombre}. ${exercise.descripcion} '
        '${exercise.series} series de ${exercise.repeticiones} repeticiones. '
        'Descanso ${exercise.descansoSegundos} segundos.';
    if (onTap == null && exercise.completado) {
      return '$base Completado.';
    }
    return base;
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final completado = exercise.completado;
    final background = completado ? colors.sparkMuted : colors.surface;
    final isInteractive = onTap != null;

    return Semantics(
      label: _semanticLabel(),
      button: isInteractive,
      toggled: isInteractive ? completado : null,
      excludeSemantics: true,
      child: Material(
        color: background,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: completado
                  ? null
                  : Border.all(color: colors.borderStrong),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: colors.surfaceVariant,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    completado
                        ? LucideIcons.checkCircle2
                        : LucideIcons.dumbbell,
                    size: 20,
                    color: colors.textPrimary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        exercise.nombre,
                        style: AppTextStyles.bodyLarge(colors)
                            .copyWith(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        exercise.descripcion,
                        style: AppTextStyles.bodyMedium(colors)
                            .copyWith(color: colors.textSecondary),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          _Chip(
                            label:
                                '${exercise.series} × ${exercise.repeticiones}',
                          ),
                          _Chip(label: '${exercise.descansoSegundos}s'),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: colors.surfaceVariant,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: AppTextStyles.labelSmall(colors)
            .copyWith(color: colors.textPrimary),
      ),
    );
  }
}
