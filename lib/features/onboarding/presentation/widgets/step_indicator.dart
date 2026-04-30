import 'package:fitai/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class StepIndicator extends StatelessWidget {
  const StepIndicator({
    required this.currentStep,
    required this.totalSteps,
    super.key,
  });

  final int currentStep;
  final int totalSteps;

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (var i = 0; i < totalSteps; i++) ...[
            _Dot(
              isCurrent: i == currentStep,
              isCompleted: i < currentStep,
            ),
            if (i < totalSteps - 1) const SizedBox(width: 8),
          ],
        ],
      );
}

class _Dot extends StatelessWidget {
  const _Dot({required this.isCurrent, required this.isCompleted});

  final bool isCurrent;
  final bool isCompleted;

  @override
  Widget build(BuildContext context) {
    final size = isCurrent ? 12.0 : 8.0;
    final color = isCurrent || isCompleted
        ? AppColors.sparkInk
        : AppColors.border;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}
