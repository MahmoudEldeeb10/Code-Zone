// Picks the right file for the platform:
// screen_mode_web.dart on the web, screen_mode_native.dart everywhere else.
export 'screen_mode_native.dart'
    if (dart.library.js_interop) 'screen_mode_web.dart';
