import 'package:flutter/widgets.dart';

enum ScreenSize { mobile, tablet, desktop }

/// Decides which layout to use from the screen width.
class Responsive {
  Responsive._();

  static const double tabletBreakpoint = 600;
  static const double desktopBreakpoint = 1024;

  /// On very wide screens the content stops growing at this width.
  static const double maxContentWidth = 1100;

  static ScreenSize of(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    if (width >= desktopBreakpoint) return ScreenSize.desktop;
    if (width >= tabletBreakpoint) return ScreenSize.tablet;
    return ScreenSize.mobile;
  }
}
