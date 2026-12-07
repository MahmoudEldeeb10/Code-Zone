import 'dart:js_interop';

import 'package:web/web.dart' as web;

/// Browser: makes the whole page fullscreen.
Future<void> enterFullscreenMode() async {
  try {
    await web.document.documentElement?.requestFullscreen().toDart;
  } catch (_) {
    // The browser refused. The player still fills the window, so ignore it.
  }
}

/// Leaves the browser fullscreen (if it is still on).
Future<void> exitFullscreenMode() async {
  try {
    if (web.document.fullscreenElement != null) {
      await web.document.exitFullscreen().toDart;
    }
  } catch (_) {
    // Nothing to do.
  }
}
