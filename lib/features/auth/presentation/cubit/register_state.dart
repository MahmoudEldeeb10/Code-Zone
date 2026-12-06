import 'package:equatable/equatable.dart';

import '../../../../core/network/app_exception.dart';
import '../../data/models/user_model.dart';
import 'submit_status.dart';

class RegisterState extends Equatable {
  const RegisterState({
    this.status = SubmitStatus.initial,
    this.user,
    this.error,
  });

  final SubmitStatus status;

  /// Set when [status] is success.
  final UserModel? user;

  /// Set when [status] is failure.
  final AppException? error;

  @override
  List<Object?> get props => [status, user, error];
}