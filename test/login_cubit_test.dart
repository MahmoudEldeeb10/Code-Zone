import 'package:code_zone/core/network/app_exception.dart';
import 'package:code_zone/core/storage/local_storage.dart';
import 'package:code_zone/features/auth/data/repositories/mock_auth_repository.dart';
import 'package:code_zone/features/auth/presentation/cubit/login_cubit.dart';
import 'package:code_zone/features/auth/presentation/cubit/login_state.dart';
import 'package:code_zone/features/auth/presentation/cubit/submit_status.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late MockAuthRepository repository;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    repository = MockAuthRepository(LocalStorage(prefs), delay: Duration.zero);
  });

  test('emits loading and then success', () async {
    final cubit = LoginCubit(repository);

    // Start listening BEFORE calling login, so we do not miss any state.
    final expectation = expectLater(
      cubit.stream,
      emitsInOrder([
        isA<LoginState>().having(
          (s) => s.status,
          'status',
          SubmitStatus.loading,
        ),
        isA<LoginState>().having(
          (s) => s.status,
          'status',
          SubmitStatus.success,
        ),
      ]),
    );

    await cubit.login(email: 'ahmed@email.com', password: '12345678');
    await expectation;

    expect(cubit.state.user?.email, 'ahmed@email.com');
  });

  test('emits failure with the error when login fails', () async {
    final cubit = LoginCubit(repository);

    await cubit.login(
      email: MockAuthRepository.wrongEmail,
      password: '12345678',
    );

    expect(cubit.state.status, SubmitStatus.failure);
    expect(cubit.state.error?.type, ExceptionType.unauthorized);
  });
}
