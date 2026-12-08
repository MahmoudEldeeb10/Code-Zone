import 'package:equatable/equatable.dart';

import '../../../../core/network/app_exception.dart';
import '../../../auth/presentation/cubit/submit_status.dart';

class ChangePasswordState extends Equatable {
  const ChangePasswordState({this.status = SubmitStatus.initial, this.error});

  final SubmitStatus status;

  /// Set when [status] is failure.
  final AppException? error;

  @override
  List<Object?> get props => [status, error];
}
