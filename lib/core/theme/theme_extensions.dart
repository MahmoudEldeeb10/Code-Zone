import 'package:flutter/material.dart';

import '../constants/app_text_styles.dart';

/// Short helpers to read the current theme from any widget.
///
///   context.colors.primary          -> green
///   context.colors.onSurfaceVariant -> secondary text color
///   context.text.headlineLarge      -> big title (h1)
extension ThemeContext on BuildContext {
  ColorScheme get colors => Theme.of(this).colorScheme;

  TextTheme get text => Theme.of(this).textTheme;

  /// Normal body text but in the secondary (grey-green) color.
  TextStyle get bodySecondary {
    return (text.bodyMedium ?? AppTextStyles.body).copyWith(
      color: colors.onSurfaceVariant,
    );
  }
}