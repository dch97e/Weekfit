import 'package:fitai/core/theme/theme_mode_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';

class ThemeToggleButton extends ConsumerWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return IconButton(
      icon: Icon(isDark ? LucideIcons.sun : LucideIcons.moon),
      tooltip: isDark ? 'Modo claro' : 'Modo oscuro',
      onPressed: () => ref
          .read(themeModeControllerProvider.notifier)
          .toggle(MediaQuery.platformBrightnessOf(context)),
    );
  }
}
