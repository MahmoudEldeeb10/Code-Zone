import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/localization/locale_cubit.dart';
import '../../../../core/theme/theme_cubit.dart';
import '../../../../core/theme/theme_extensions.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';

/// TEMPORARY account screen: user info, dark mode, language and logout.
/// The full screen comes in Phase 4.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final user = context.watch<AuthCubit>().state.user;
    final bool isDark = context.watch<ThemeCubit>().state == ThemeMode.dark;
    final String languageCode = context.watch<LocaleCubit>().state.languageCode;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navAccount)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        children: [
          if (user != null) ...[
            Card(
              child: ListTile(
                title: Text(user.fullName, style: context.text.titleMedium),
                subtitle: Text(user.email),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
          ],
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(l10n.settingsDarkMode),
                    value: isDark,
                    onChanged: (value) =>
                        context.read<ThemeCubit>().setDark(value),
                  ),
                  const Divider(),
                  const SizedBox(height: AppSpacing.md),
                  Text(l10n.settingsLanguage, style: context.text.titleMedium),
                  const SizedBox(height: AppSpacing.md),
                  SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<String>(
                      segments: [
                        ButtonSegment(
                          value: LocaleCubit.arabic,
                          label: Text(l10n.languageArabic),
                        ),
                        ButtonSegment(
                          value: LocaleCubit.english,
                          label: Text(l10n.languageEnglish),
                        ),
                      ],
                      selected: {languageCode},
                      onSelectionChanged: (selection) => context
                          .read<LocaleCubit>()
                          .setLanguage(selection.first),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          // Logout button in the same style as the design (light red).
          InkWell(
            onTap: () => context.read<AuthCubit>().logout(),
            borderRadius: BorderRadius.circular(AppRadius.medium),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: context.colors.errorContainer,
                borderRadius: BorderRadius.circular(AppRadius.medium),
              ),
              child: Text(
                l10n.logout,
                style: context.text.titleMedium?.copyWith(
                  color: context.colors.error,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
