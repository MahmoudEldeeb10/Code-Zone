import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theme/theme_extensions.dart';
import '../../../auth/data/models/user_model.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../widgets/account_links_card.dart';
import '../widgets/logout_button.dart';
import '../widgets/preferences_card.dart';
import '../widgets/profile_card.dart';

/// The account tab.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  /// Asks "Do you want to log out?" before logging out.
  Future<void> _confirmLogout(BuildContext context) async {
    final l10n = context.l10n;

    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(l10n.logout),
          content: Text(l10n.logoutConfirmMessage),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l10n.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              style: TextButton.styleFrom(
                foregroundColor: dialogContext.colors.error,
              ),
              child: Text(l10n.logout),
            ),
          ],
        );
      },
    );

    if (confirmed == true && context.mounted) {
      context.read<AuthCubit>().logout();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    // select = rebuild only when the user's data changes.
    final UserModel? user = context.select(
      (AuthCubit cubit) => cubit.state.user,
    );

    // The user is null for a moment while logging out.
    if (user == null) return const SizedBox.shrink();

    final Widget profileCard = ProfileCard(user: user);
    final Widget logout = LogoutButton(
      onPressed: () => _confirmLogout(context),
    );
    final Widget preferences = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.preferencesSection, style: context.text.bodySmall),
        const SizedBox(height: AppSpacing.sm),
        const PreferencesCard(),
      ],
    );
    const Widget links = AccountLinksCard();

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final bool isWide = constraints.maxWidth >= 840;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.screenPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.navAccount, style: context.text.headlineLarge),
                  const SizedBox(height: AppSpacing.xl),
                  if (isWide)
                    // Big screen: profile and logout on one side,
                    // settings on the other side.
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 340,
                          child: Column(
                            children: [
                              profileCard,
                              const SizedBox(height: AppSpacing.lg),
                              logout,
                            ],
                          ),
                        ),
                        const SizedBox(width: AppSpacing.xxl),
                        Expanded(
                          child: Column(
                            children: [
                              preferences,
                              const SizedBox(height: AppSpacing.lg),
                              links,
                            ],
                          ),
                        ),
                      ],
                    )
                  else
                    Column(
                      children: [
                        profileCard,
                        const SizedBox(height: AppSpacing.xl),
                        preferences,
                        const SizedBox(height: AppSpacing.lg),
                        links,
                        const SizedBox(height: AppSpacing.lg),
                        logout,
                      ],
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
