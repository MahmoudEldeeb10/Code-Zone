import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/network/app_exception.dart';
import '../../../../core/utils/validators.dart';
import '../../data/models/user_model.dart';
import '../../data/repositories/auth_repository.dart';
import 'register_state.dart';
import 'submit_status.dart';

/// Handles the register form: loading, success and failure.
class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit(this._repository) : super(const RegisterState());

  final AuthRepository _repository;

  Future<void> register({
    required String fullName,
    required String email,
    required String phone,
    required String governorate,
    required String password,
  }) async {
    emit(const RegisterState(status: SubmitStatus.loading));

    try {
      final UserModel user = await _repository.register(
        fullName: fullName.trim(),
        email: email.trim(),
        // Arabic digits become normal digits, spaces are removed.
        phone: Validators.normalizeDigits(phone).replaceAll(' ', ''),
        governorate: governorate,
        password: password,
      );
      emit(RegisterState(status: SubmitStatus.success, user: user));
    } on AppException catch (error) {
      emit(RegisterState(status: SubmitStatus.failure, error: error));
    } catch (_) {
      emit(
        const RegisterState(
          status: SubmitStatus.failure,
          error: AppException(ExceptionType.unknown),
        ),
      );
    }
  }
}
