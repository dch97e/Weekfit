import 'package:fitai/core/router/routes.dart';
import 'package:fitai/core/theme/app_colors.dart';
import 'package:fitai/core/theme/app_text_styles.dart';
import 'package:fitai/shared/widgets/adaptive_scroll_column.dart';
import 'package:fitai/shared/widgets/outlined_app_button.dart';
import 'package:fitai/shared/widgets/primary_button.dart';
import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: AdaptiveScrollColumn(
              children: [
                const Spacer(),
                Semantics(
                  header: true,
                  child: Text(
                    'WeekFit',
                    style: AppTextStyles.displayLarge,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Tu plan de entrenamiento, generado para ti.',
                  style: AppTextStyles.bodyLarge.copyWith(
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const Spacer(),
                PrimaryButton(
                  label: 'Crear cuenta',
                  onPressed: () => const RegisterRoute().push<void>(context),
                ),
                const SizedBox(height: 12),
                OutlinedAppButton(
                  label: 'Iniciar sesión',
                  onPressed: () => const LoginRoute().push<void>(context),
                ),
              ],
            ),
          ),
        ),
      );
}
