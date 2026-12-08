import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/localization/locale_cubit.dart';
import '../../../../core/theme/theme_cubit.dart';
import '../../../../core/widgets/option_sheet.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/app_settings.dart';
import '../cubit/settings_cubit.dart';
import 'settings_rows.dart';

/// The card with the app and learning preferences.
class PreferencesCard extends StatelessWidget {
  const PreferencesCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    // watch = rebuild this card when one of the values changes.
    final String languageCode = context.watch<LocaleCubit>().state.languageCode;
    final bool isDark = context.watch<ThemeCubit>().state == ThemeMode.dark;
    final AppSettings settings = context.watch<SettingsCubit>().state;

    return SettingsCard(
      children: [
        SettingsRow(
          title: l10n.settingsLanguage,
          value: languageCode == LocaleCubit.arabic
              ? l10n.languageArabic
              : l10n.languageEnglish,
          onTap: () => _chooseLanguage(context, languageCode),
        ),
        SettingsRow(
          title: l10n.settingsDarkMode,
          trailing: Switch(
            value: isDark,
            onChanged: (value) => context.read<ThemeCubit>().setDark(value),
          ),
          onTap: () => context.read<ThemeCubit>().setDark(!isDark),
        ),
        SettingsRow(
          title: l10n.lessonNotifications,
          trailing: Switch(
            value: settings.notificationsEnabled,
            onChanged: (value) {
              context.read<SettingsCubit>().setNotifications(value);
            },
          ),
          onTap: () {
            context.read<SettingsCubit>().setNotifications(
              !settings.notificationsEnabled,
            );
          },
        ),
        SettingsRow(
          title: l10n.wifiOnlyDownloads,
          trailing: Switch(
            value: settings.wifiOnlyDownloads,
            onChanged: (value) {
              context.read<SettingsCubit>().setWifiOnly(value);
            },
          ),
          onTap: () {
            context.read<SettingsCubit>().setWifiOnly(
              !settings.wifiOnlyDownloads,
            );
          },
        ),
        SettingsRow(
          title: l10n.defaultVideoQuality,
          value: _qualityLabel(l10n, settings.videoQuality),
          onTap: () => _chooseQuality(context, settings.videoQuality),
        ),
      ],
    );
  }

  Future<void> _chooseLanguage(BuildContext context, String current) async {
    final l10n = context.l10n;

    final String? chosen = await showOptionSheet<String>(
      context: context,
      title: l10n.chooseLanguage,
      selected: current,
      options: [
        OptionItem(LocaleCubit.arabic, l10n.languageArabic),
        OptionItem(LocaleCubit.english, l10n.languageEnglish),
      ],
    );

    if (chosen != null && chosen != current && context.mounted) {
      context.read<LocaleCubit>().setLanguage(chosen);
    }
  }

  Future<void> _chooseQuality(BuildContext context, String current) async {
    final l10n = context.l10n;

    final String? chosen = await showOptionSheet<String>(
      context: context,
      title: l10n.chooseQuality,
      selected: current,
      options: [
        for (final String key in VideoQuality.all)
          OptionItem(key, _qualityLabel(l10n, key)),
      ],
    );

    if (chosen != null && chosen != current && context.mounted) {
      context.read<SettingsCubit>().setVideoQuality(chosen);
    }
  }

  String _qualityLabel(AppLocalizations l10n, String key) {
    switch (key) {
      case VideoQuality.q1080:
        return l10n.quality1080;
      case VideoQuality.q720:
        return l10n.quality720;
      case VideoQuality.q480:
        return l10n.quality480;
      case VideoQuality.q360:
        return l10n.quality360;
      default:
        return l10n.qualityAuto;
    }
  }
}
