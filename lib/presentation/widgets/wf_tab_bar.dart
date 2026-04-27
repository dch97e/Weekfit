import 'dart:ui';

import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import 'package:fitai/l10n/generated/app_localizations.dart';

class WfTabBar extends StatelessWidget {
  final int activeIndex;
  final ValueChanged<int> onTap;

  const WfTabBar({super.key, required this.activeIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context)!;
    final tabs = [
      _TabItem(icon: Icons.grid_view_rounded, label: l.tabPlan),
      _TabItem(icon: Icons.radio_button_checked, label: l.tabToday),
      _TabItem(icon: Icons.trending_up, label: l.tabProgress),
      _TabItem(icon: Icons.person_outline_rounded, label: l.tabYou),
    ];

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.85),
            border: const Border(top: BorderSide(color: AppColors.ink200)),
          ),
          padding: const EdgeInsets.only(top: 8, bottom: 24),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(tabs.length, (i) {
              final isActive = i == activeIndex;
              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => onTap(i),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        tabs[i].icon,
                        size: 22,
                        color: isActive ? AppColors.ink900 : AppColors.ink500,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        tabs[i].label,
                        style: AppTypography.caption.copyWith(
                          fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                          color: isActive ? AppColors.ink900 : AppColors.ink500,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _TabItem {
  final IconData icon;
  final String label;
  const _TabItem({required this.icon, required this.label});
}
