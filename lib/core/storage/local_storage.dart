import 'package:shared_preferences/shared_preferences.dart';

/// Small wrapper around SharedPreferences.
/// The rest of the app uses this class and never touches the keys directly.
class LocalStorage {
  LocalStorage(this._prefs);

  final SharedPreferences _prefs;

  static const String _themeKey = 'theme_mode';
  static const String _languageKey = 'language_code';

  // ---------- Theme ----------
  String? get savedThemeMode => _prefs.getString(_themeKey);

  Future<void> saveThemeMode(String value) {
    return _prefs.setString(_themeKey, value);
  }

  // ---------- Language ----------
  String? get savedLanguageCode => _prefs.getString(_languageKey);

  Future<void> saveLanguageCode(String value) {
    return _prefs.setString(_languageKey, value);
  }
}
