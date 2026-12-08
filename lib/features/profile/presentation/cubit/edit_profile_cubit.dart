import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/network/app_exception.dart';
import '../../../../core/utils/validators.dart';
import '../../../auth/data/models/user_model.dart';
import '../../../auth/presentation/cubit/submit_status.dart';
import '../../data/repositories/profile_repository.dart';
import 'edit_profile_state.dart';

/// Handles the "edit profile" form: loading, success and failure.
class EditProfileCubit extends Cubit<EditProfileState> {
  EditProfileCubit(this._repository) : super(const EditProfileState());

  final ProfileRepository _repository;

  Future<void> save({
    required String fullName,
    required String phone,
    required String governorate,
  }) async {
    emit(const EditProfileState(status: SubmitStatus.loading));

    try {
      final UserModel user = await _repository.updateProfile(
        fullName: fullName.trim(),
        // Arabic digits become normal digits, spaces are removed.
        phone: Validators.normalizeDigits(phone).replaceAll(' ', ''),
        governorate: governorate,
      );
      emit(EditProfileState(status: SubmitStatus.success, user: user));
    } on AppException catch (error) {
      emit(EditProfileState(status: SubmitStatus.failure, error: error));
    } catch (_) {
      emit(
        const EditProfileState(
          status: SubmitStatus.failure,
          error: AppException(ExceptionType.unknown),
        ),
      );
    }
  }
}
