import 'package:shared_preferences/shared_preferences.dart';

/// Small wrapper around SharedPreferences.
/// The rest of the app uses this class and never touches the keys directly.
class LocalStorage {
  LocalStorage(this._prefs);

  final SharedPreferences _prefs;

  static const String _themeKey = 'theme_mode';
  static const String _languageKey = 'language_code';
  static const String _tokenKey = 'auth_token';
  static const String _userKey = 'saved_user';
  static const String _enrollmentsKey = 'mock_enrollments';
  static const String _progressKey = 'lesson_progress';
  static const String _notificationsKey = 'setting_notifications';
  static const String _wifiOnlyKey = 'setting_wifi_only';
  static const String _videoQualityKey = 'setting_video_quality';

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

  // ---------- Login token ----------
  // NOTE: SharedPreferences is NOT encrypted. Before releasing the app,
  // we will move the token to secure storage.
  String? get authToken => _prefs.getString(_tokenKey);

  Future<void> saveAuthToken(String token) {
    return _prefs.setString(_tokenKey, token);
  }

  Future<void> clearAuthToken() {
    return _prefs.remove(_tokenKey);
  }

  // ---------- Last known user (JSON text) ----------
  // The mock repository uses this as its fake database.
  String? get savedUserJson => _prefs.getString(_userKey);

  Future<void> saveUserJson(String json) {
    return _prefs.setString(_userKey, json);
  }

  // ---------- Course subscriptions (JSON text) ----------
  // Only the mock repositories use this, as a fake database.
  // The real backend will keep the subscriptions on the server.
  String? get savedEnrollmentsJson => _prefs.getString(_enrollmentsKey);

  Future<void> saveEnrollmentsJson(String json) {
    return _prefs.setString(_enrollmentsKey, json);
  }

  // ---------- Lesson progress (JSON text) ----------
  // Where the student stopped in each lesson, and which lessons are done.
  String? get savedProgressJson => _prefs.getString(_progressKey);

  Future<void> saveProgressJson(String json) {
    return _prefs.setString(_progressKey, json);
  }

  // ---------- App settings ----------
  bool get notificationsEnabled => _prefs.getBool(_notificationsKey) ?? true;

  Future<void> saveNotificationsEnabled(bool value) {
    return _prefs.setBool(_notificationsKey, value);
  }

  bool get wifiOnlyDownloads => _prefs.getBool(_wifiOnlyKey) ?? true;

  Future<void> saveWifiOnlyDownloads(bool value) {
    return _prefs.setBool(_wifiOnlyKey, value);
  }

  /// A key like 'auto' or '720'. 'auto' is the default.
  String get videoQuality => _prefs.getString(_videoQualityKey) ?? 'auto';

  Future<void> saveVideoQuality(String value) {
    return _prefs.setString(_videoQualityKey, value);
  }
}
