import 'package:flutter/material.dart';

import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theme/theme_extensions.dart';

/// The big green app name at the top of the auth screens.
class AuthBrand extends StatelessWidget {
  const AuthBrand({super.key, this.isLarge = true});

  final bool isLarge;

  @override
  Widget build(BuildContext context) {
    return Text(
      context.l10n.appName,
      style: context.text.headlineLarge?.copyWith(
        color: context.colors.primary,
        fontSize: isLarge ? 38 : 24,
      ),
    );
  }
}
