import 'package:flutter/material.dart';

import '../constants/app_spacing.dart';
import '../theme/theme_extensions.dart';

/// One choice in [showOptionSheet].
class OptionItem<T> {
  const OptionItem(this.value, this.label);

  final T value;
  final String label;
}

/// Shows a list of choices from the bottom of the screen.
/// Returns the chosen value, or null if the sheet was closed.
Future<T?> showOptionSheet<T>({
  required BuildContext context,
  required String title,
  required List<OptionItem<T>> options,
  required T selected,
}) {
  return showModalBottomSheet<T>(
    context: context,
    showDragHandle: true,
    // On big screens the sheet does not stretch over the whole width.
    constraints: const BoxConstraints(maxWidth: 560),
    builder: (context) {
      return SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.xl,
                0,
                AppSpacing.xl,
                AppSpacing.md,
              ),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(title, style: context.text.titleLarge),
              ),
            ),
            for (final OptionItem<T> option in options)
              ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xl,
                ),
                title: Text(option.label),
                trailing: option.value == selected
                    ? Icon(Icons.check_rounded, color: context.colors.primary)
                    : null,
                onTap: () => Navigator.of(context).pop(option.value),
              ),
            const SizedBox(height: AppSpacing.md),
          ],
        ),
      );
    },
  );
}
