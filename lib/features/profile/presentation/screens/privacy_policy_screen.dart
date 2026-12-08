import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theme/theme_extensions.dart';

/// The privacy policy page.
/// TODO: the texts in the ARB files are a SAMPLE. Replace them with your
/// real privacy policy before releasing the app.
class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    final List<(String, String)> sections = [
      (l10n.privacyDataTitle, l10n.privacyDataBody),
      (l10n.privacyUseTitle, l10n.privacyUseBody),
      (l10n.privacyChoicesTitle, l10n.privacyChoicesBody),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(l10n.privacyPolicy)),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.screenPadding),
              children: [
                Text(l10n.privacyIntro, style: context.bodySecondary),
                for (final (String title, String body) in sections) ...[
                  const SizedBox(height: AppSpacing.xl),
                  Text(title, style: context.text.titleMedium),
                  const SizedBox(height: AppSpacing.sm),
                  Text(body, style: context.bodySecondary),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
