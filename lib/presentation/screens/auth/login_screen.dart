import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:fitai/l10n/generated/app_localizations.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/responsive/responsive_layout.dart';
import '../../providers/auth_provider.dart';
import '../../../core/widgets/app_logo.dart';
import '../../widgets/wf_button.dart';
import '../../widgets/wf_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final auth = context.read<AuthProvider>();
    final success = await auth.login(
      email: _emailCtrl.text.trim(),
      password: _passwordCtrl.text,
    );
    if (success && mounted) {
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = S.of(context)!;
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: SafeArea(
        child: ContentConstraint(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.screenPadding),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: AppSpacing.space10),
                  const Center(child: AppLogo.medium()),
                  const SizedBox(height: AppSpacing.space8),
                  Text(l.loginTitle, style: AppTypography.h1),
                  const SizedBox(height: AppSpacing.space8),
                  WfTextField(
                    label: l.loginEmail,
                    controller: _emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) return l.validationRequired;
                      if (!v.contains('@')) return l.validationEmail;
                      return null;
                    },
                  ),
                  const SizedBox(height: AppSpacing.space5),
                  WfTextField(
                    label: l.loginPassword,
                    controller: _passwordCtrl,
                    obscureText: true,
                    validator: (v) {
                      if (v == null || v.isEmpty) return l.validationRequired;
                      if (v.length < 6) return l.validationPasswordShort;
                      return null;
                    },
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      child: Text(l.loginForgotPassword),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.space6),
                  WfButton(
                    label: l.loginButton,
                    onPressed: auth.isLoading ? null : _submit,
                  ),
                  const SizedBox(height: AppSpacing.space5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(l.loginNoAccount, style: AppTypography.small),
                      TextButton(
                        onPressed: () => context.go('/register'),
                        child: Text(l.loginRegister),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
