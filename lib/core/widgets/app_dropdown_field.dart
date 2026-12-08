import 'package:flutter/material.dart';

import '../constants/app_spacing.dart';
import '../theme/theme_extensions.dart';

/// Dropdown with a label above it, styled like [AppTextField].
class AppDropdownField extends StatelessWidget {
  const AppDropdownField({
    super.key,
    required this.label,
    required this.hint,
    required this.items,
    required this.onChanged,
    this.initialValue,
    this.validator,
    this.enabled = true,
  });

  final String label;
  final String hint;
  final List<DropdownMenuItem<String>> items;
  final ValueChanged<String?> onChanged;

  /// The value selected when the screen opens (must be one of the items).
  final String? initialValue;

  final FormFieldValidator<String>? validator;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: context.text.labelMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        DropdownButtonFormField<String>(
          initialValue: initialValue,
          items: items,
          onChanged: enabled ? onChanged : null,
          validator: validator,
          isExpanded: true,
          borderRadius: BorderRadius.circular(AppRadius.medium),
          icon: const Icon(Icons.keyboard_arrow_down_rounded),
          hint: Text(hint, style: context.bodySecondary),
        ),
      ],
    );
  }
}
