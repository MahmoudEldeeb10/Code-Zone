import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/network/app_exception.dart';
import '../../data/models/user_model.dart';
import '../../data/repositories/auth_repository.dart';
import 'login_state.dart';
import 'submit_status.dart';

/// Handles the login form: loading, success and failure.
class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._repository) : super(const LoginState());

  final AuthRepository _repository;

  Future<void> login({required String email, required String password}) async {
    emit(const LoginState(status: SubmitStatus.loading));

    try {
      final UserModel user = await _repository.login(
        email: email.trim(),
        password: password,
      );
      emit(LoginState(status: SubmitStatus.success, user: user));
    } on AppException catch (error) {
      emit(LoginState(status: SubmitStatus.failure, error: error));
    } catch (_) {
      // Any other unexpected error. Without this the button
      // would stay in the loading state forever.
      emit(
        const LoginState(
          status: SubmitStatus.failure,
          error: AppException(ExceptionType.unknown),
        ),
      );
    }
  }
}
