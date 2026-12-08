import 'dart:convert';

import '../../../../core/network/app_exception.dart';
import '../../../../core/storage/local_storage.dart';
import '../../../auth/data/models/user_model.dart';
import 'profile_repository.dart';

/// Fake profile service used while there is no backend.
class MockProfileRepository implements ProfileRepository {
  MockProfileRepository(
    this._storage, {
    this.delay = const Duration(milliseconds: 800),
  });

  final LocalStorage _storage;

  /// Fake network time. Tests pass Duration.zero to run fast.
  final Duration delay;

  /// Set it to true (temporarily) to see the error messages.
  static bool simulateError = false;

  /// Type this as the current password to see the "wrong password" message.
  static const String wrongPassword = 'wrong-password';

  @override
  Future<UserModel> updateProfile({
    required String fullName,
    required String phone,
    required String governorate,
  }) async {
    await Future<void>.delayed(delay);
    if (simulateError) throw const AppException(ExceptionType.noInternet);

    final String? json = _storage.savedUserJson;
    if (json == null) throw const AppException(ExceptionType.unauthorized);

    final UserModel old = UserModel.fromJson(
      jsonDecode(json) as Map<String, dynamic>,
    );

    final UserModel updated = UserModel(
      id: old.id,
      fullName: fullName,
      email: old.email, // The email cannot be changed here.
      phone: phone,
      governorate: governorate,
      joinedAt: old.joinedAt,
    );

    await _storage.saveUserJson(jsonEncode(updated.toJson()));
    return updated;
  }

  @override
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    await Future<void>.delayed(delay);
    if (simulateError) throw const AppException(ExceptionType.noInternet);

    // The mock has no real passwords, so only this value is "wrong".
    if (currentPassword == wrongPassword) {
      throw const AppException(ExceptionType.unauthorized);
    }
  }
}
