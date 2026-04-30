import 'package:fitai/core/router/routes.dart';
import 'package:fitai/core/theme/app_colors.dart';
import 'package:fitai/core/theme/app_text_styles.dart';
import 'package:fitai/features/auth/presentation/providers/auth_provider.dart';
import 'package:fitai/shared/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class LoginScreen extends HookConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final emailCtrl = useTextEditingController();
    final passwordCtrl = useTextEditingController();
    final isLoading = useState(false);
    final emailError = useState<String?>(null);
    final passwordError = useState<String?>(null);

    Future<void> onSubmit() async {
      emailError.value = null;
      passwordError.value = null;

      if (!emailCtrl.text.contains('@')) {
        emailError.value = 'Email inválido';
        return;
      }
      if (passwordCtrl.text.isEmpty) {
        passwordError.value = 'Introduce tu contraseña';
        return;
      }

      isLoading.value = true;
      await ref
          .read(currentUserProvider.notifier)
          .signIn(emailCtrl.text, passwordCtrl.text);
      isLoading.value = false;

      if (context.mounted) const HomeRoute().go(context);
    }

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Iniciar sesión', style: AppTextStyles.headlineMedium),
              const SizedBox(height: 8),
              Text(
                'Bienvenido de vuelta',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 32),
              _Field(
                label: 'Email',
                controller: emailCtrl,
                keyboardType: TextInputType.emailAddress,
                error: emailError.value,
              ),
              const SizedBox(height: 16),
              _Field(
                label: 'Contraseña',
                controller: passwordCtrl,
                obscure: true,
                error: passwordError.value,
              ),
              const Spacer(),
              PrimaryButton(
                label: 'Entrar',
                isLoading: isLoading.value,
                onPressed: onSubmit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({
    required this.label,
    required this.controller,
    this.obscure = false,
    this.keyboardType,
    this.error,
  });

  final String label;
  final TextEditingController controller;
  final bool obscure;
  final TextInputType? keyboardType;
  final String? error;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTextStyles.labelLarge),
          const SizedBox(height: 6),
          TextField(
            controller: controller,
            obscureText: obscure,
            keyboardType: keyboardType,
          ),
          if (error != null) ...[
            const SizedBox(height: 6),
            Text(
              error!,
              style: AppTextStyles.labelSmall.copyWith(color: AppColors.error),
            ),
          ],
        ],
      );
}
