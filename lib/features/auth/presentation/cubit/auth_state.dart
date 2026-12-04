import 'package:equatable/equatable.dart';

import '../../data/models/user_model.dart';

/// unknown = we are still checking the saved session when the app starts.
enum AuthStatus { unknown, authenticated, unauthenticated }

class AuthState extends Equatable {
  const AuthState({this.status = AuthStatus.unknown, this.user});

  final AuthStatus status;

  /// Not null only when [status] is authenticated.
  final UserModel? user;

  @override
  List<Object?> get props => [status, user];
}