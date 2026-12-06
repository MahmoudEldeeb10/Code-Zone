import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/network/app_exception.dart';
import '../../data/repositories/auth_repository.dart';
import 'forgot_password_state.dart';
import 'submit_status.dart';

/// Handles the "send reset link" request.
class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  ForgotPasswordCubit(this._repository) : super(const ForgotPasswordState());

  final AuthRepository _repository;

  Future<void> sendResetLink(String email) async {
    emit(const ForgotPasswordState(status: SubmitStatus.loading));

    try {
      await _repository.forgotPassword(email: email.trim());
      emit(const ForgotPasswordState(status: SubmitStatus.success));
    } on AppException catch (error) {
      emit(ForgotPasswordState(status: SubmitStatus.failure, error: error));
    } catch (_) {
      emit(
        const ForgotPasswordState(
          status: SubmitStatus.failure,
          error: AppException(ExceptionType.unknown),
        ),
      );
    }
  }
}
