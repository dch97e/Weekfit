import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_durations.dart';

class WfStepDots extends StatelessWidget {
  final int count;
  final int current;

  const WfStepDots({super.key, required this.count, required this.current});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(count, (i) {
        return Expanded(
          child: AnimatedContainer(
            duration: AppDurations.base,
            curve: AppCurves.easeOut,
            height: 4,
            margin: EdgeInsets.only(right: i < count - 1 ? 6 : 0),
            decoration: BoxDecoration(
              color: i <= current ? AppColors.ink900 : AppColors.ink100,
              borderRadius: BorderRadius.circular(999),
            ),
          ),
        );
      }),
    );
  }
}
