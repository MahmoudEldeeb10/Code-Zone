import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/user_model.dart';
import '../../data/repositories/auth_repository.dart';
import 'auth_state.dart';

/// Knows if someone is logged in. Lives for the whole life of the app.
class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._repository) : super(const AuthState());

  final AuthRepository _repository;

  /// Called once when the app starts.
  Future<void> checkSession() async {
    try {
      final UserModel? user = await _repository.getCurrentUser();
      if (user == null) {
        emit(const AuthState(status: AuthStatus.unauthenticated));
      } else {
        emit(AuthState(status: AuthStatus.authenticated, user: user));
      }
    } catch (_) {
      // If the saved session cannot be read, treat the user as logged out.
      emit(const AuthState(status: AuthStatus.unauthenticated));
    }
  }

  /// Called by the login / register screens after they succeed.
  void onAuthenticated(UserModel user) {
    emit(AuthState(status: AuthStatus.authenticated, user: user));
  }

  /// Called after the student edits his profile, so the new name and details
  /// show everywhere in the app.
  void updateUser(UserModel user) {
    emit(AuthState(status: AuthStatus.authenticated, user: user));
  }

  Future<void> logout() async {
    await _repository.logout();
    emit(const AuthState(status: AuthStatus.unauthenticated));
  }
}
