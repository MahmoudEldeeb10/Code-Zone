import 'package:firebase_core/firebase_core.dart';

import 'app_exception.dart';

/// Turns a Firebase error (Auth or Firestore) into our own [AppException],
/// so the screens never need to know about Firebase.
AppException appExceptionFromFirebase(FirebaseException error) {
  switch (error.code) {
    // Wrong email or password (Firebase uses several codes for this).
    case 'invalid-credential':
    case 'wrong-password':
    case 'user-not-found':
    case 'invalid-email':
    case 'user-disabled':
    case 'unauthenticated':
    case 'requires-recent-login':
      return AppException(ExceptionType.unauthorized, message: error.code);

    case 'email-already-in-use':
      return AppException(ExceptionType.emailInUse, message: error.code);

    case 'too-many-requests':
      return AppException(ExceptionType.tooManyRequests, message: error.code);

    case 'network-request-failed':
    case 'unavailable':
      return AppException(ExceptionType.noInternet, message: error.code);

    case 'deadline-exceeded':
      return AppException(ExceptionType.timeout, message: error.code);

    // Example: the Firestore rules refused the request.
    case 'permission-denied':
      return AppException(ExceptionType.server, message: error.code);

    default:
      return AppException(ExceptionType.unknown, message: error.code);
  }
}

/// Runs a Firebase action and converts any [FirebaseException] to
/// [AppException]. An [AppException] thrown inside passes through unchanged.
Future<T> guardFirebase<T>(Future<T> Function() action) async {
  try {
    return await action();
  } on FirebaseException catch (error) {
    throw appExceptionFromFirebase(error);
  }
}
