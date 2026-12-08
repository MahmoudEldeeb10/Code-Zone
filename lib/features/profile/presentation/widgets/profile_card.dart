import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/governorates.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/theme_extensions.dart';
import '../../../../core/utils/phone_format.dart';
import '../../../auth/data/models/user_model.dart';

/// The light green card with the student's details and the "Edit" button.
class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key, required this.user});

  final UserModel user;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(AppRadius.large),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  user.fullName,
                  style: context.text.headlineMedium?.copyWith(
                    color: colors.primary,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => context.push(AppRoutes.editProfile),
                child: Text(l10n.editProfile),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),

          // Email and phone are always written left-to-right.
          Text(
            user.email,
            textDirection: TextDirection.ltr,
            style: context.text.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            formatPhone(user.phone),
            textDirection: TextDirection.ltr,
            style: context.text.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            l10n.governorateName(user.governorate),
            style: context.text.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            l10n.memberSince(user.joinedAt),
            style: context.text.bodySmall?.copyWith(
              color: colors.onSurface.withValues(alpha: 0.65),
            ),
          ),
        ],
      ),
    );
  }
}
