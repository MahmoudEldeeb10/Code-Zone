import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/network/app_exception.dart';
import '../../../../core/network/firebase_error_mapper.dart';
import '../../../auth/data/models/user_model.dart';
import 'profile_repository.dart';

/// Real profile changes with Firebase.
class FirebaseProfileRepository implements ProfileRepository {
  FirebaseProfileRepository({FirebaseAuth? auth, FirebaseFirestore? firestore})
    : _auth = auth ?? FirebaseAuth.instance,
      _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  User _currentUser() {
    final User? user = _auth.currentUser;
    if (user == null) throw const AppException(ExceptionType.unauthorized);
    return user;
  }

  @override
  Future<UserModel> updateProfile({
    required String fullName,
    required String phone,
    required String governorate,
  }) {
    return guardFirebase(() async {
      final User user = _currentUser();

      await _firestore.collection('users').doc(user.uid).update({
        'full_name': fullName.trim(),
        'phone': phone.trim(),
        'governorate': governorate,
      });

      return UserModel(
        id: user.uid,
        fullName: fullName.trim(),
        email: user.email ?? '',
        phone: phone.trim(),
        governorate: governorate,
        joinedAt: user.metadata.creationTime ?? DateTime.now(),
      );
    });
  }

  @override
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) {
    return guardFirebase(() async {
      final User user = _currentUser();
      final String? email = user.email;
      if (email == null) throw const AppException(ExceptionType.unauthorized);

      // Firebase wants a recent login before a password change, so we confirm
      // the current password first. A wrong one gives "unauthorized", and the
      // screen shows "the current password is incorrect".
      final AuthCredential credential = EmailAuthProvider.credential(
        email: email,
        password: currentPassword,
      );
      await user.reauthenticateWithCredential(credential);
      await user.updatePassword(newPassword);
    });
  }
}
