import '../models/user_model.dart';

/// Everything the app can do about authentication.
/// Cubits depend on this class only, so we can swap the mock for the
/// real API later without touching any screen.
///
/// All methods throw [AppException] when something goes wrong.
abstract class AuthRepository {
  /// Restores the saved session. Returns null if nobody is logged in.
  Future<UserModel?> getCurrentUser();

  Future<UserModel> login({required String email, required String password});

  Future<UserModel> register({
    required String fullName,
    required String email,
    required String phone,
    required String governorate,
    required String password,
  });

  Future<void> forgotPassword({required String email});

  Future<void> logout();
}
