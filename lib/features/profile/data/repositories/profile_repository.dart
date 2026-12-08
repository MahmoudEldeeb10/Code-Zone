import '../../../auth/data/models/user_model.dart';

/// Changing the student's own data.
/// Throws [AppException] when something goes wrong.
abstract class ProfileRepository {
  /// Saves the new details and returns the updated user.
  Future<UserModel> updateProfile({
    required String fullName,
    required String phone,
    required String governorate,
  });

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  });
}
