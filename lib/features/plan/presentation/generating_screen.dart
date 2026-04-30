import 'dart:async';

import 'package:fitai/core/router/routes.dart';
import 'package:fitai/core/theme/app_colors.dart';
import 'package:fitai/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class GeneratingScreen extends HookConsumerWidget {
  const GeneratingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    useEffect(
      () {
        final timer = Timer(const Duration(seconds: 5), () {
          if (context.mounted) const HomeRoute().go(context);
        });
        return timer.cancel;
      },
      const [],
    );

    final colors = AppColors.of(context);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: Semantics(
              liveRegion: true,
              container: true,
              label: 'Creando tu plan. Estamos diseñando una semana '
                  'ajustada a tus objetivos.',
              child: ExcludeSemantics(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(color: colors.sparkInk),
                    const SizedBox(height: 32),
                    Text(
                      'Creando tu plan…',
                      style: AppTextStyles.headlineMedium(colors),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Estamos diseñando una semana ajustada a tus objetivos.',
                      style: AppTextStyles.bodyMedium(colors)
                          .copyWith(color: colors.textSecondary),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
