import 'package:flutter/material.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/storage/local_storage.dart';

Future<void> main() async {
  // Needed because we use plugins before runApp.
  WidgetsFlutterBinding.ensureInitialized();

  // Web: clean addresses like /courses instead of /#/courses.
  // (It does nothing on Android and iOS.)
  usePathUrlStrategy();

  final SharedPreferences prefs = await SharedPreferences.getInstance();

  runApp(CodeZoneApp(storage: LocalStorage(prefs)));
}