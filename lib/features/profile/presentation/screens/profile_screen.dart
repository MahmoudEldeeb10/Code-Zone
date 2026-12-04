import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/localization/locale_cubit.dart';
import '../../../../core/theme/theme_cubit.dart';
import '../../../../core/theme/theme_extensions.dart';

/// TEMPORARY account screen. It only has the dark mode switch and the
/// language selector for now. The full screen comes in Phase 4.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bool isDark = context.watch<ThemeCubit>().state == ThemeMode.dark;
    final String languageCode = context.watch<LocaleCubit>().state.languageCode;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navAccount)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        children: [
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
        ],
      ),
    );
  }
}
