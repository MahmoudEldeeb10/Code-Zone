import 'dart:async';

import 'package:flutter/foundation.dart';

/// Tells the router to re-run its redirect whenever the auth state changes.
/// It lives as long as the app, so it is never disposed.
class AuthRefreshNotifier extends ChangeNotifier {
  AuthRefreshNotifier(Stream<dynamic> stream) {
    _subscription = stream.listen((_) => notifyListeners());
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
