import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/auth_state.dart';
import '../../data/repositories/admin_repository.dart';

/// unknown = we are still checking.
enum AdminAccess { unknown, admin, notAdmin }

/// Knows if the logged-in account is a teacher. Lives for the whole app.
/// It checks again every time somebody logs in, and resets when he logs out.
class AdminAccessCubit extends Cubit<AdminAccess> {
  AdminAccessCubit({
    required AdminRepository repository,
    required AuthCubit authCubit,
  }) : _repository = repository,
       super(AdminAccess.unknown) {
    _onAuthStatus(authCubit.state.status);
    _subscription = authCubit.stream
        .map((state) => state.status)
        .distinct() // Ignore changes that are not login / logout.
        .listen(_onAuthStatus);
  }

  final AdminRepository _repository;
  late final StreamSubscription<AuthStatus> _subscription;

  /// Every check gets a number. The answer of an old check (an old user) is
  /// ignored, so a student never sees the teacher panel by mistake.
  int _checkNumber = 0;

  void _onAuthStatus(AuthStatus status) {
    _checkNumber++;

    switch (status) {
      case AuthStatus.unknown:
        emit(AdminAccess.unknown);
      case AuthStatus.unauthenticated:
        emit(AdminAccess.notAdmin);
      case AuthStatus.authenticated:
        emit(AdminAccess.unknown);
        _check(_checkNumber);
    }
  }

  Future<void> _check(int number) async {
    bool isAdmin;
    try {
      isAdmin = await _repository.isAdmin();
    } catch (_) {
      isAdmin = false; // When in doubt, no access.
    }

    if (isClosed || number != _checkNumber) return;
    emit(isAdmin ? AdminAccess.admin : AdminAccess.notAdmin);
  }

  @override
  Future<void> close() {
    _subscription.cancel();
    return super.close();
  }
}
