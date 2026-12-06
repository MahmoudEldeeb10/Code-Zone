import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/utils/responsive.dart';

/// The page layout shared by login, register and forgot password.
///
/// Phone: content starts at the top and the [footer] stays at the bottom.
/// Tablet / desktop: everything sits in a centered card.
class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    super.key,
    required this.child,
    this.footer,
    this.appBar,
  });

  /// The main content (usually a form).
  final Widget child;

  /// Optional link at the bottom, e.g. "Already have an account? Log in".
  final Widget? footer;

  final PreferredSizeWidget? appBar;

  @override
  Widget build(BuildContext context) {
    final bool isWide = Responsive.of(context) != ScreenSize.mobile;

    // On phones we leave some space above the content (unless there is
    // an app bar, which already gives space).
    final double topPadding = (isWide || appBar != null)
        ? AppSpacing.screenPadding
        : AppSpacing.xxxl * 1.5;

    return Scaffold(
      appBar: appBar,
      body: SafeArea(
        child: Align(
          alignment: isWide ? Alignment.center : Alignment.topCenter,
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.screenPadding,
              topPadding,
              AppSpacing.screenPadding,
              AppSpacing.screenPadding,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: SizedBox(
                width: double.infinity,
                child: isWide ? _buildCard() : child,
              ),
            ),
          ),
        ),
      ),
      // On phones the keyboard covers this bar while typing.
      bottomNavigationBar: (isWide || footer == null)
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: footer,
              ),
            ),
    );
  }

  Widget _buildCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxxl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            child,
            if (footer != null) ...[
              const SizedBox(height: AppSpacing.xl),
              footer!,
            ],
          ],
        ),
      ),
    );
  }
}