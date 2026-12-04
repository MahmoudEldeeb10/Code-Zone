import 'dart:convert';

import '../../../../core/network/app_exception.dart';
import '../../../../core/storage/local_storage.dart';
import '../models/user_model.dart';
import 'auth_repository.dart';

/// Fake authentication used while there is no backend.
/// It waits a little (like a real network call) so we can see loading states.
class MockAuthRepository implements AuthRepository {
  MockAuthRepository(
    this._storage, {
    this.delay = const Duration(milliseconds: 900),
  });

  final LocalStorage _storage;

  /// Fake network time. Tests pass Duration.zero to run fast.
  final Duration delay;

  // Special emails to test error messages.
  static const String offlineEmail = 'offline@test.com';
  static const String errorEmail = 'error@test.com';
  static const String wrongEmail = 'wrong@test.com'; // login only

  @override
  Future<UserModel?> getCurrentUser() async {
    if (_storage.authToken == null) return null;
    return _readSavedUser();
  }

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(delay);
    _throwIfTestEmail(email);
    if (_normalize(email) == wrongEmail) {
      throw const AppException(ExceptionType.unauthorized);
    }

    // If this email registered before, return that user. Otherwise create
    // a demo user (same data as the account design).
    final UserModel? saved = _readSavedUser();
    final UserModel user = (saved != null && saved.email == _normalize(email))
        ? saved
        : UserModel(
            id: '1',
            fullName: 'أحمد محمد علي',
            email: _normalize(email),
            phone: '01012345678',
            governorate: 'cairo',
            joinedAt: DateTime(2025, 7, 1),
          );

    await _saveSession(user);
    return user;
  }

  @override
  Future<UserModel> register({
    required String fullName,
    required String email,
    required String phone,
    required String governorate,
    required String password,
  }) async {
    await Future<void>.delayed(delay);
    _throwIfTestEmail(email);

    final UserModel user = UserModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      fullName: fullName.trim(),
      email: _normalize(email),
      phone: phone.trim(),
      governorate: governorate,
      joinedAt: DateTime.now(),
    );

    await _saveSession(user);
    return user;
  }

  @override
  Future<void> forgotPassword({required String email}) async {
    await Future<void>.delayed(delay);
    _throwIfTestEmail(email);
  }

  @override
  Future<void> logout() async {
    // Only the token is removed. The saved user stays as our "database"
    // so the same account can log in again.
    await _storage.clearAuthToken();
  }

  // ---------- Helpers ----------

  String _normalize(String email) => email.trim().toLowerCase();

  void _throwIfTestEmail(String email) {
    final String value = _normalize(email);
    if (value == offlineEmail) {
      throw const AppException(ExceptionType.noInternet);
    }
    if (value == errorEmail) {
      throw const AppException(ExceptionType.server);
    }
  }

  UserModel? _readSavedUser() {
    final String? json = _storage.savedUserJson;
    if (json == null) return null;
    return UserModel.fromJson(jsonDecode(json) as Map<String, dynamic>);
  }

  Future<void> _saveSession(UserModel user) async {
    await _storage.saveAuthToken('mock-token');
    await _storage.saveUserJson(jsonEncode(user.toJson()));
  }
}
