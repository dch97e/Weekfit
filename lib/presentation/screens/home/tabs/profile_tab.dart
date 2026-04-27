import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fitai/l10n/generated/app_localizations.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/locale_provider.dart';
import '../../../widgets/wf_button.dart';
import '../../../widgets/wf_top_bar.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context)!;
    final auth = context.watch<AuthProvider>();
    final localeProvider = context.watch<LocaleProvider>();
    final currentLocale = localeProvider.locale ?? const Locale('es');

    return ContentConstraint(
      child: Column(
        children: [
          WfTopBar(title: l.profileTitle),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenPadding,
                16,
                AppSpacing.screenPadding,
                100,
              ),
              children: [
                // Avatar + name
                Center(
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 36,
                        backgroundColor: AppColors.lime100,
                        child: Text(
                          _initials(auth.user?.name ?? 'U'),
                          style: AppTypography.h2
                              .copyWith(color: AppColors.ink900),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        auth.user?.name ?? '',
                        style: AppTypography.h3,
                      ),
                      if (auth.user?.email != null)
                        Text(
                          auth.user!.email,
                          style: AppTypography.caption,
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                // Language selector
                Text(l.profileLanguage, style: AppTypography.h3),
                const SizedBox(height: 8),
                _LanguageTile(
                  label: l.profileSpanish,
                  locale: const Locale('es'),
                  isSelected: currentLocale.languageCode == 'es',
                  onTap: () => localeProvider.setLocale(const Locale('es')),
                ),
                const SizedBox(height: 4),
                _LanguageTile(
                  label: l.profileEnglish,
                  locale: const Locale('en'),
                  isSelected: currentLocale.languageCode == 'en',
                  onTap: () => localeProvider.setLocale(const Locale('en')),
                ),
                const SizedBox(height: 32),

                // Logout
                WfButton(
                  label: l.profileLogout,
                  variant: WfButtonVariant.ghost,
                  onPressed: () => auth.logout(),
                ),
                const SizedBox(height: 24),

                // Version
                Center(
                  child: Text(
                    l.profileVersion,
                    style: AppTypography.caption
                        .copyWith(color: AppColors.ink300),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.isNotEmpty ? name[0].toUpperCase() : 'U';
  }
}

class _LanguageTile extends StatelessWidget {
  final String label;
  final Locale locale;
  final bool isSelected;
  final VoidCallback onTap;

  const _LanguageTile({
    required this.label,
    required this.locale,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.lime50 : AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.lime400 : AppColors.ink200,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(label, style: AppTypography.body),
            ),
            if (isSelected)
              const Icon(Icons.check, size: 20, color: AppColors.lime600),
          ],
        ),
      ),
    );
  }
}
