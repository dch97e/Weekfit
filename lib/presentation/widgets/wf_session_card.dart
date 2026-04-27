import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import '../../domain/models/workout_session.dart';
import 'wf_chip.dart';
import 'package:fitai/l10n/generated/app_localizations.dart';

class WfSessionCard extends StatelessWidget {
  final WorkoutSession session;
  final VoidCallback? onTap;

  const WfSessionCard({super.key, required this.session, this.onTap});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context)!;
    final isDone = session.state == SessionState.done;
    final isToday = session.state == SessionState.today;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.space4),
        decoration: BoxDecoration(
          color: isDone ? AppColors.lime400 : AppColors.surface,
          borderRadius: AppRadius.mdBr,
          boxShadow: isDone ? null : AppShadows.shadow2,
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: isDone
                    ? AppColors.ink900.withValues(alpha: 0.12)
                    : AppColors.lime50,
                borderRadius: BorderRadius.circular(12),
              ),
              alignment: Alignment.center,
              child: isDone
                  ? const Icon(Icons.check, color: AppColors.ink900, size: 22)
                  : Text(session.emoji, style: const TextStyle(fontSize: 22)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    session.title,
                    style: AppTypography.bodyMedium.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColors.ink900,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    session.meta,
                    style: AppTypography.caption.copyWith(
                      color: isDone
                          ? AppColors.ink900.withValues(alpha: 0.7)
                          : AppColors.ink500,
                    ),
                  ),
                ],
              ),
            ),
            if (isToday) WfChip(label: l.chipToday, variant: WfChipVariant.today),
            if (!isDone && !isToday)
              const Icon(Icons.chevron_right, size: 20, color: AppColors.ink300),
          ],
        ),
      ),
    );
  }
}
