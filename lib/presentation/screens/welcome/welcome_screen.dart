import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:fitai/l10n/generated/app_localizations.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/responsive/responsive_layout.dart';
import '../../../core/widgets/app_logo.dart';
import '../../widgets/wf_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: SafeArea(
        child: ContentConstraint(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.screenPadding),
            child: ResponsiveLayout(
              phone: _WelcomeContent(l: l),
              tablet: Center(child: _WelcomeContent(l: l)),
            ),
          ),
        ),
      ),
    );
  }
}

class _WelcomeContent extends StatelessWidget {
  final S l;
  const _WelcomeContent({required this.l});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Spacer(flex: 2),
        const AppLogo.large(),
        const SizedBox(height: AppSpacing.space10),
        Text(
          l.welcomeTitle,
          style: AppTypography.h1,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.space3),
        Text(
          l.welcomeSubtitle,
          style: AppTypography.body,
          textAlign: TextAlign.center,
        ),
        const Spacer(flex: 3),
        WfButton(
          label: l.welcomeGetStarted,
          onPressed: () => context.go('/register'),
        ),
        const SizedBox(height: AppSpacing.space3),
        WfButton(
          label: l.welcomeAlreadyHaveAccount,
          variant: WfButtonVariant.ghost,
          onPressed: () => context.go('/login'),
        ),
        const SizedBox(height: AppSpacing.space8),
      ],
    );
  }
}
