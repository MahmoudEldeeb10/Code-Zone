import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/app_links.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theme/theme_extensions.dart';
import '../../../../core/utils/app_snackbar.dart';
import '../widgets/settings_rows.dart';

/// Frequently asked questions and the ways to contact us.
class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    final List<(String, String)> faqs = [
      (l10n.faq1Question, l10n.faq1Answer),
      (l10n.faq2Question, l10n.faq2Answer),
      (l10n.faq3Question, l10n.faq3Answer),
      (l10n.faq4Question, l10n.faq4Answer),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(l10n.helpSupport)),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.screenPadding),
              children: [
                Text(l10n.helpFaqTitle, style: context.text.titleLarge),
                const SizedBox(height: AppSpacing.md),
                SettingsCard(
                  children: [
                    for (final (String question, String answer) in faqs)
                      _FaqTile(question: question, answer: answer),
                  ],
                ),
                const SizedBox(height: AppSpacing.xxl),

                Text(l10n.helpContactTitle, style: context.text.titleLarge),
                const SizedBox(height: AppSpacing.xs),
                Text(l10n.helpContactHint, style: context.text.bodySmall),
                const SizedBox(height: AppSpacing.md),
                SettingsCard(
                  children: [
                    _ContactTile(
                      icon: Icons.email_outlined,
                      label: l10n.fieldEmail,
                      value: AppLinks.supportEmail,
                    ),
                    _ContactTile(
                      icon: Icons.phone_outlined,
                      label: l10n.fieldPhone,
                      value: AppLinks.supportPhone,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A question that opens to show the answer.
class _FaqTile extends StatelessWidget {
  const _FaqTile({required this.question, required this.answer});

  final String question;
  final String answer;

  @override
  Widget build(BuildContext context) {
    // Removes the default lines around the expanded tile.
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        childrenPadding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          0,
          AppSpacing.lg,
          AppSpacing.lg,
        ),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        title: Text(
          question,
          style: context.text.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        children: [Text(answer, style: context.bodySecondary)],
      ),
    );
  }
}

/// A contact option. Tapping it copies the value.
class _ContactTile extends StatelessWidget {
  const _ContactTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  Future<void> _copy(BuildContext context) async {
    final String message = context.l10n.copiedMessage;
    await Clipboard.setData(ClipboardData(text: value));
    if (context.mounted) showAppSnackBar(context, message);
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      leading: Icon(icon, color: context.colors.primary),
      title: Text(label, style: context.text.bodySmall),
      subtitle: Text(
        value,
        textDirection: TextDirection.ltr,
        style: context.text.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
      ),
      trailing: Icon(
        Icons.copy_rounded,
        size: 20,
        color: context.colors.onSurfaceVariant,
      ),
      onTap: () => _copy(context),
    );
  }
}
