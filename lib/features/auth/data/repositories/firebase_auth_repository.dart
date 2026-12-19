import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/network/app_exception.dart';
import '../../../../core/network/firebase_error_mapper.dart';
import '../models/user_model.dart';
import 'auth_repository.dart';

/// Real authentication with Firebase.
/// - Firebase Auth keeps the email and the password.
/// - Firestore keeps the rest of the profile in the document users/{uid}.
class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuthRepository({FirebaseAuth? auth, FirebaseFirestore? firestore})
    : _auth = auth ?? FirebaseAuth.instance,
      _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  DocumentReference<Map<String, dynamic>> _profileOf(String uid) {
    return _firestore.collection('users').doc(uid);
  }

  @override
  Future<UserModel?> getCurrentUser() {
    return guardFirebase(() async {
      // On the web the saved login is restored a moment after the app starts,
      // so we wait for the first answer instead of reading currentUser.
      final User? user = await _auth.authStateChanges().first;
      if (user == null) return null;
      return _readUser(user);
    });
  }

  @override
  Future<UserModel> login({required String email, required String password}) {
    return guardFirebase(() async {
      final UserCredential credential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return _readUser(credential.user!);
    });
  }

  @override
  Future<UserModel> register({
    required String fullName,
    required String email,
    required String phone,
    required String governorate,
    required String password,
  }) {
    return guardFirebase(() async {
      final UserCredential credential = await _auth
          .createUserWithEmailAndPassword(
            email: email.trim(),
            password: password,
          );
      final User user = credential.user!;

      try {
        await _profileOf(user.uid).set({
          'full_name': fullName.trim(),
          'email': user.email ?? email.trim(),
          'phone': phone.trim(),
          'governorate': governorate,
          'created_at': FieldValue.serverTimestamp(),
        });
      } catch (_) {
        // An account without a profile is useless. Remove it so the student
        // can simply try again.
        try {
          await user.delete();
        } catch (_) {}
        rethrow;
      }

      return UserModel(
        id: user.uid,
        fullName: fullName.trim(),
        email: user.email ?? email.trim(),
        phone: phone.trim(),
        governorate: governorate,
        joinedAt: user.metadata.creationTime ?? DateTime.now(),
      );
    });
  }

  @override
  Future<void> forgotPassword({required String email}) {
    return guardFirebase(() async {
      try {
        await _auth.sendPasswordResetEmail(email: email.trim());
      } on FirebaseAuthException catch (error) {
        // Unknown email: stay silent. The screen says "if this email is
        // registered..." so we never reveal who has an account.
        if (error.code != 'user-not-found') rethrow;
      }
    });
  }

  @override
  Future<void> logout() {
    return guardFirebase(() => _auth.signOut());
  }

  /// Builds our [UserModel] from the Firebase user + the Firestore profile.
  Future<UserModel> _readUser(User user) async {
    final snapshot = await _profileOf(user.uid).get();
    final Map<String, dynamic>? data = snapshot.data();

    if (data == null) {
      // The account exists but has no profile (should not happen).
      await _auth.signOut();
      throw const AppException(ExceptionType.unknown);
    }

    return UserModel(
      id: user.uid,
      fullName: data['full_name'] as String,
      email: user.email ?? '',
      phone: data['phone'] as String,
      governorate: data['governorate'] as String,
      joinedAt: user.metadata.creationTime ?? DateTime.now(),
    );
  }
}
