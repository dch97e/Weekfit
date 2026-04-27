import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';

class WfTopBar extends StatelessWidget {
  final String title;
  final VoidCallback? onBack;
  final Widget? action;

  const WfTopBar({super.key, required this.title, this.onBack, this.action});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenPadding,
        12,
        AppSpacing.screenPadding,
        8,
      ),
      child: Row(
        children: [
          if (onBack != null)
            GestureDetector(
              onTap: onBack,
              child: const Padding(
                padding: EdgeInsets.only(right: 12),
                child: Icon(Icons.chevron_left, size: 26, color: AppColors.ink900),
              ),
            ),
          Text(title, style: AppTypography.h2),
          const Spacer(),
          if (action != null) action!,
        ],
      ),
    );
  }
}
