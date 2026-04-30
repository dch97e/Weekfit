import 'package:fitai/core/theme/app_colors.dart';
import 'package:fitai/core/theme/app_text_styles.dart';
import 'package:fitai/core/utils/animation_extensions.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class OnboardingOption extends StatelessWidget {
  const OnboardingOption({
    required this.label,
    required this.selected,
    this.onTap,
    super.key,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Semantics(
        label: label,
        button: true,
        selected: selected,
        inMutuallyExclusiveGroup: true,
        excludeSemantics: true,
        child: AnimatedContainer(
          duration: context.animatedDuration(const Duration(milliseconds: 200)),
          curve: Curves.easeInOut,
          decoration: BoxDecoration(
            color: selected ? AppColors.sparkMuted : AppColors.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected ? AppColors.sparkInk : AppColors.borderStrong,
              width: selected ? 2 : 1,
            ),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(12),
              child: Container(
                constraints: const BoxConstraints(minHeight: 56),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(label, style: AppTextStyles.bodyLarge),
                    ),
                    if (selected)
                      const Icon(
                        LucideIcons.check,
                        size: 20,
                        color: AppColors.sparkInk,
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
}
