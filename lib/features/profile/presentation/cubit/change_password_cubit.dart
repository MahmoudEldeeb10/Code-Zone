import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/network/app_exception.dart';
import '../../../auth/presentation/cubit/submit_status.dart';
import '../../data/repositories/profile_repository.dart';
import 'change_password_state.dart';

/// Handles the "change password" form.
class ChangePasswordCubit extends Cubit<ChangePasswordState> {
  ChangePasswordCubit(this._repository) : super(const ChangePasswordState());

  final ProfileRepository _repository;

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    emit(const ChangePasswordState(status: SubmitStatus.loading));

    try {
      await _repository.changePassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
      );
      emit(const ChangePasswordState(status: SubmitStatus.success));
    } on AppException catch (error) {
      emit(ChangePasswordState(status: SubmitStatus.failure, error: error));
    } catch (_) {
      emit(
        const ChangePasswordState(
          status: SubmitStatus.failure,
          error: AppException(ExceptionType.unknown),
        ),
      );
    }
  }
}
