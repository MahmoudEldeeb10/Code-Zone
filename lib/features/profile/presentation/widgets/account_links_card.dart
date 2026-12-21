import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/router/app_routes.dart';
import '../../../admin/presentation/cubit/admin_access_cubit.dart';
import 'settings_rows.dart';

/// Teacher panel (teachers only), change password, help and support,
/// privacy policy.
class AccountLinksCard extends StatelessWidget {
  const AccountLinksCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    // select = rebuild only when this true/false value changes.
    final bool isAdmin = context.select(
      (AdminAccessCubit cubit) => cubit.state == AdminAccess.admin,
    );

    return SettingsCard(
      children: [
        if (isAdmin)
          SettingsRow(
            title: l10n.adminPanelTitle,
            showChevron: true,
            onTap: () => context.push(AppRoutes.admin),
          ),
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
