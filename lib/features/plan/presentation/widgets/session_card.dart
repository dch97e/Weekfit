import 'package:fitai/core/theme/app_colors.dart';
import 'package:fitai/core/theme/app_text_styles.dart';
import 'package:fitai/features/plan/domain/entities/session.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class SessionCard extends StatelessWidget {
  const SessionCard({required this.session, this.onTap, super.key});

  final Session session;
  final VoidCallback? onTap;

  String _semanticLabel() {
    final estado = session.estado == SessionEstado.completada
        ? 'Completada'
        : 'Pendiente';
    return '${session.diaNombre}. ${session.nombre}. '
        '${session.duracionEstimadaMin} minutos, '
        '${session.exercises.length} ejercicios. $estado.';
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final completada = session.estado == SessionEstado.completada;
    final background = completada ? colors.sparkMuted : colors.surface;

    return Semantics(
      label: _semanticLabel(),
      button: onTap != null,
      excludeSemantics: true,
      child: Material(
        color: background,
        borderRadius: BorderRadius.circular(16),
        shadowColor: completada ? Colors.transparent : const Color(0x0A000000),
        elevation: completada ? 0 : 2,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: completada ? null : Border.all(color: colors.border),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        session.diaNombre,
                        style: AppTextStyles.labelSmall(colors),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        session.nombre,
                        style: AppTextStyles.titleLarge(colors),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${session.duracionEstimadaMin} min · '
                        '${session.exercises.length} ejercicios',
                        style: AppTextStyles.bodyMedium(colors)
                            .copyWith(color: colors.textSecondary),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Icon(
                  completada
                      ? LucideIcons.checkCircle2
                      : LucideIcons.chevronRight,
                  size: 24,
                  color: completada
                      ? colors.textPrimary
                      : colors.textSecondary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
