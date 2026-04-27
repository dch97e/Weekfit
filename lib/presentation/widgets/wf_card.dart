import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_spacing.dart';

class WfCard extends StatelessWidget {
  final Widget child;
  final bool accent;
  final VoidCallback? onTap;
  final EdgeInsets? padding;

  const WfCard({
    super.key,
    required this.child,
    this.accent = false,
    this.onTap,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: padding ?? const EdgeInsets.all(AppSpacing.space4),
        decoration: BoxDecoration(
          color: accent ? AppColors.lime400 : AppColors.surface,
          borderRadius: AppRadius.mdBr,
          boxShadow: accent ? null : AppShadows.shadow2,
        ),
        child: child,
      ),
    );
  }
}
