import 'package:code_zone/core/network/app_exception.dart';
import 'package:code_zone/core/storage/local_storage.dart';
import 'package:code_zone/features/auth/data/repositories/mock_auth_repository.dart';
import 'package:code_zone/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:code_zone/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late MockAuthRepository repository;

  setUp(() async {
    // Fake empty storage for every test.
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    repository = MockAuthRepository(LocalStorage(prefs), delay: Duration.zero);
  });

  group('MockAuthRepository', () {
    test('has no session at the start', () async {
      expect(await repository.getCurrentUser(), isNull);
    });

    test('login returns the user and saves the session', () async {
      final user = await repository.login(
        email: 'Ahmed@Email.com',
        password: '12345678',
      );

      expect(user.email, 'ahmed@email.com'); // lower-cased
      expect(await repository.getCurrentUser(), user);
    });

    test('register saves the new user', () async {
      final user = await repository.register(
        fullName: 'Sara Ali',
        email: 'sara@email.com',
        phone: '01123456789',
        governorate: 'giza',
        password: '12345678',
      );

      expect(user.fullName, 'Sara Ali');
      expect(user.governorate, 'giza');
      expect(await repository.getCurrentUser(), user);
    });

    test('logout clears the session', () async {
      await repository.login(email: 'ahmed@email.com', password: '12345678');
      await repository.logout();

      expect(await repository.getCurrentUser(), isNull);
    });

    test('offline test email throws a noInternet error', () {
      expect(
        repository.login(
          email: MockAuthRepository.offlineEmail,
          password: '12345678',
        ),
        throwsA(
          isA<AppException>().having(
            (e) => e.type,
            'type',
            ExceptionType.noInternet,
          ),
        ),
      );
    });

    test('wrong test email throws an unauthorized error on login', () {
      expect(
        repository.login(
          email: MockAuthRepository.wrongEmail,
          password: '12345678',
        ),
        throwsA(
          isA<AppException>().having(
            (e) => e.type,
            'type',
            ExceptionType.unauthorized,
          ),
        ),
      );
    });
  });

  group('AuthCubit', () {
    test('starts as unknown', () {
      expect(AuthCubit(repository).state.status, AuthStatus.unknown);
    });

    test(
      'checkSession gives unauthenticated when nobody is logged in',
      () async {
        final cubit = AuthCubit(repository);
        await cubit.checkSession();

        expect(cubit.state.status, AuthStatus.unauthenticated);
      },
    );

    test('checkSession restores a saved session', () async {
      final user = await repository.login(
        email: 'ahmed@email.com',
        password: '12345678',
      );

      final cubit = AuthCubit(repository);
      await cubit.checkSession();

      expect(cubit.state.status, AuthStatus.authenticated);
      expect(cubit.state.user, user);
    });

    test('logout makes the state unauthenticated', () async {
      final user = await repository.login(
        email: 'ahmed@email.com',
        password: '12345678',
      );
      final cubit = AuthCubit(repository)..onAuthenticated(user);

      await cubit.logout();

      expect(cubit.state.status, AuthStatus.unauthenticated);
    });
  });
}
