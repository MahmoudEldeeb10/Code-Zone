import 'package:flutter/material.dart';

/// Shows a short message at the bottom, replacing any previous one.
void showAppSnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}
