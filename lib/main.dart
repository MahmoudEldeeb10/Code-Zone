import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/storage/local_storage.dart';
import 'firebase_options.dart';
 Future<void> main() async {
  // Needed because we use plugins before runApp.
  WidgetsFlutterBinding.ensureInitialized();

  // Web: clean addresses like /courses instead of /#/courses.
  // (It does nothing on Android and iOS.)
  usePathUrlStrategy();

  // Connects the app to our Firebase project (settings come from the file
  // that "flutterfire configure" generated).
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final SharedPreferences prefs = await SharedPreferences.getInstance();

  runApp(CodeZoneApp(storage: LocalStorage(prefs)));
}
