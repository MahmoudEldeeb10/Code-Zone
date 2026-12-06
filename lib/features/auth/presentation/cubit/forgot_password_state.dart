import 'package:equatable/equatable.dart';

import '../../../../core/network/app_exception.dart';
import 'submit_status.dart';

class ForgotPasswordState extends Equatable {
  const ForgotPasswordState({this.status = SubmitStatus.initial, this.error});

  final SubmitStatus status;

  /// Set when [status] is failure.
  final AppException? error;

  @override
  List<Object?> get props => [status, error];
}
