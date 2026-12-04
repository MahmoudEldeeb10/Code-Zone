import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/constants/app_spacing.dart';
import 'core/localization/l10n_extension.dart';
import 'core/localization/locale_cubit.dart';
import 'core/theme/theme_cubit.dart';
import 'core/theme/theme_extensions.dart';

/// TEMPORARY screen to test language and theme switching.
/// It will be deleted in Phase 2C.
class ThemePreviewScreen extends StatelessWidget {
  const ThemePreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    // watch = rebuild this widget when the value changes.
    final bool isDark = context.watch<ThemeCubit>().state == ThemeMode.dark;
    final String languageCode = context.watch<LocaleCubit>().state.languageCode;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.appName)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        children: [
          Text(l10n.homeGreeting, style: context.text.headlineLarge),
          const SizedBox(height: AppSpacing.xl),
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
                    // read = just call a method, no rebuild needed here.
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
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        onDestinationSelected: (_) {},
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.menu_book_outlined),
            label: l10n.navCourses,
          ),
          NavigationDestination(
            icon: const Icon(Icons.credit_card_outlined),
            label: l10n.navMyCourses,
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline),
            label: l10n.navAccount,
          ),
        ],
      ),
    );
  }
}
