import 'package:equatable/equatable.dart';

import '../../../../core/network/app_exception.dart';
import '../../../auth/data/models/user_model.dart';
import '../../../auth/presentation/cubit/submit_status.dart';

class EditProfileState extends Equatable {
  const EditProfileState({
    this.status = SubmitStatus.initial,
    this.user,
    this.error,
  });

  final SubmitStatus status;

  /// The updated user. Set when [status] is success.
  final UserModel? user;

  /// Set when [status] is failure.
  final AppException? error;

  @override
  List<Object?> get props => [status, user, error];
}
