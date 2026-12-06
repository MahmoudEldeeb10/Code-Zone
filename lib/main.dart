import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/storage/local_storage.dart';

Future<void> main() async {
  // Needed because we use plugins before runApp.
  WidgetsFlutterBinding.ensureInitialized();

  final SharedPreferences prefs = await SharedPreferences.getInstance();

  runApp(CodeZoneApp(storage: LocalStorage(prefs)));
}

