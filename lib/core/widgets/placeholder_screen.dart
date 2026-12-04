import 'package:flutter/material.dart';

import '../constants/app_spacing.dart';
import '../localization/l10n_extension.dart';
import '../theme/theme_extensions.dart';

/// TEMPORARY screen used until the real screens are built.
class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.construction_rounded,
              size: 48,
              color: context.colors.primary,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(context.l10n.comingSoon, style: context.text.titleMedium),
          ],
        ),
      ),
    );
  }
}
