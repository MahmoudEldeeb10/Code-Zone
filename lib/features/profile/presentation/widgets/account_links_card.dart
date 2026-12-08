import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/router/app_routes.dart';
import 'settings_rows.dart';

/// Change password, help and support, privacy policy.
class AccountLinksCard extends StatelessWidget {
  const AccountLinksCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return SettingsCard(
      children: [
        SettingsRow(
          title: l10n.changePassword,
          showChevron: true,
          onTap: () => context.push(AppRoutes.changePassword),
        ),
        SettingsRow(
          title: l10n.helpSupport,
          showChevron: true,
          onTap: () => context.push(AppRoutes.helpSupport),
        ),
        SettingsRow(
          title: l10n.privacyPolicy,
          showChevron: true,
          onTap: () => context.push(AppRoutes.privacyPolicy),
        ),
      ],
    );
  }
}
