import 'package:fitai/core/router/routes.dart';
import 'package:fitai/core/theme/app_colors.dart';
import 'package:fitai/core/theme/app_text_styles.dart';
import 'package:fitai/features/auth/presentation/providers/auth_provider.dart';
import 'package:fitai/shared/widgets/adaptive_scroll_column.dart';
import 'package:fitai/shared/widgets/app_text_field.dart';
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
    final emailFocus = useFocusNode();
    final passwordFocus = useFocusNode();
    final isLoading = useState(false);
    final emailError = useState<String?>(null);
    final passwordError = useState<String?>(null);

    Future<void> onSubmit() async {
      emailError.value = null;
      passwordError.value = null;

      if (!emailCtrl.text.contains('@')) {
        emailError.value = 'Email inválido';
        emailFocus.requestFocus();
        return;
      }
      if (passwordCtrl.text.isEmpty) {
        passwordError.value = 'Introduce tu contraseña';
        passwordFocus.requestFocus();
        return;
      }

      isLoading.value = true;
      await ref
          .read(currentUserProvider.notifier)
          .signIn(emailCtrl.text, passwordCtrl.text);
      isLoading.value = false;

      if (context.mounted) const HomeRoute().go(context);
    }

    final colors = AppColors.of(context);

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: AutofillGroup(
            child: AdaptiveScrollColumn(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    'Iniciar sesión',
                    style: AppTextStyles.headlineMedium(colors),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Bienvenido de vuelta',
                  style: AppTextStyles.bodyMedium(colors)
                      .copyWith(color: colors.textSecondary),
                ),
                const SizedBox(height: 32),
                AppTextField(
                  label: 'Email',
                  controller: emailCtrl,
                  focusNode: emailFocus,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.username],
                  error: emailError.value,
                  onSubmitted: (_) => passwordFocus.requestFocus(),
                ),
                const SizedBox(height: 16),
                AppTextField(
                  label: 'Contraseña',
                  controller: passwordCtrl,
                  focusNode: passwordFocus,
                  obscureText: true,
                  textInputAction: TextInputAction.done,
                  autofillHints: const [AutofillHints.password],
                  error: passwordError.value,
                  onSubmitted: (_) => onSubmit(),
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
      ),
    );
  }
}
