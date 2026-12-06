import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theme/theme_extensions.dart';
import '../../../../core/utils/app_snackbar.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';

/// "Hello, Ahmed" + the big title + the notifications button.
class CoursesHeader extends StatelessWidget {
  const CoursesHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    // select = rebuild only when the user's name changes.
    final String? fullName = context.select(
      (AuthCubit cubit) => cubit.state.user?.fullName,
    );
    final String? firstName = fullName?.trim().split(' ').first;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (firstName != null) ...[
                Text(
                  l10n.greetingName(firstName),
                  style: context.text.bodySmall,
                ),
                const SizedBox(height: AppSpacing.xs),
              ],
              Text(l10n.homeGreeting, style: context.text.headlineLarge),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        IconButton(
          onPressed: () => showAppSnackBar(context, l10n.comingSoon),
          icon: const Icon(Icons.notifications_none_rounded),
          style: IconButton.styleFrom(
            backgroundColor: context.colors.surface,
            foregroundColor: context.colors.onSurface,
            fixedSize: const Size(48, 48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.medium),
              side: BorderSide(color: context.colors.outline),
            ),
          ),
        ),
      ],
    );
  }
}
