import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_typography.dart';

enum WfChipVariant { neutral, success, danger, warning, today, selected, outline }

class WfChip extends StatelessWidget {
  final String label;
  final WfChipVariant variant;

  const WfChip({super.key, required this.label, this.variant = WfChipVariant.neutral});

  @override
  Widget build(BuildContext context) {
    final (bg, fg, border) = _colors;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: AppRadius.xsBr,
        border: border != null ? Border.all(color: border) : null,
      ),
      child: Text(
        label.toUpperCase(),
        style: AppTypography.overline.copyWith(color: fg, letterSpacing: 0.44),
      ),
    );
  }

  (Color bg, Color fg, Color? border) get _colors {
    switch (variant) {
      case WfChipVariant.neutral:
        return (AppColors.ink100, AppColors.ink700, null);
      case WfChipVariant.success:
        return (const Color(0xFFE8F8EE), const Color(0xFF1A6B43), null);
      case WfChipVariant.danger:
        return (const Color(0xFFFCE6E4), const Color(0xFF8A211B), null);
      case WfChipVariant.warning:
        return (const Color(0xFFFEF5E0), const Color(0xFF7A5510), null);
      case WfChipVariant.today:
        return (AppColors.ink900, Colors.white, null);
      case WfChipVariant.selected:
        return (AppColors.ink900, Colors.white, null);
      case WfChipVariant.outline:
        return (Colors.transparent, AppColors.ink700, AppColors.ink200);
    }
  }
}
