import 'package:flutter/material.dart';

import '../../../../core/theme/theme_extensions.dart';

/// A sentence followed by a green link, e.g.
/// "New to Code Zone?  Create an account".
class AuthSwitchPrompt extends StatelessWidget {
  const AuthSwitchPrompt({
    super.key,
    required this.message,
    required this.actionLabel,
    required this.onPressed,
  });

  final String message;
  final String actionLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    // Wrap moves the link to the next line on very narrow screens.
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(message, style: context.text.bodySmall),
        TextButton(onPressed: onPressed, child: Text(actionLabel)),
      ],
    );
  }
}
