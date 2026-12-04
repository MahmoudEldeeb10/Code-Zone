import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../storage/local_storage.dart';

/// Holds the current app language and saves it on the device.
class LocaleCubit extends Cubit<Locale> {
  LocaleCubit(LocalStorage storage)
    : _storage = storage,
      super(_readSavedLocale(storage));

  final LocalStorage _storage;

  static const String arabic = 'ar';
  static const String english = 'en';

  /// Arabic is the default when nothing was saved yet.
  static Locale _readSavedLocale(LocalStorage storage) {
    final String? saved = storage.savedLanguageCode;
    return Locale(saved == english ? english : arabic);
  }

  Future<void> setLanguage(String languageCode) async {
    emit(Locale(languageCode));
    await _storage.saveLanguageCode(languageCode);
  }
}
