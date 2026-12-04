import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../storage/local_storage.dart';

/// Holds the current theme mode and saves it on the device.
class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit(LocalStorage storage)
    : _storage = storage,
      super(_readSavedMode(storage));

  final LocalStorage _storage;

  /// Light is the default when nothing was saved yet.
  static ThemeMode _readSavedMode(LocalStorage storage) {
    return storage.savedThemeMode == 'dark' ? ThemeMode.dark : ThemeMode.light;
  }

  Future<void> setDark(bool isDark) async {
    emit(isDark ? ThemeMode.dark : ThemeMode.light);
    await _storage.saveThemeMode(isDark ? 'dark' : 'light');
  }
}
