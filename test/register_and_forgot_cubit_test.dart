import 'package:code_zone/core/network/app_exception.dart';
import 'package:code_zone/core/storage/local_storage.dart';
import 'package:code_zone/features/auth/data/repositories/mock_auth_repository.dart';
import 'package:code_zone/features/auth/presentation/cubit/forgot_password_cubit.dart';
import 'package:code_zone/features/auth/presentation/cubit/register_cubit.dart';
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

  group('RegisterCubit', () {
    test('succeeds and cleans the phone number', () async {
      final cubit = RegisterCubit(repository);

      await cubit.register(
        fullName: ' Sara Ali ',
        email: 'sara@email.com',
        phone: '٠١١٢٣٤٥٦٧٨٩',
        governorate: 'giza',
        password: '12345678',
      );

      expect(cubit.state.status, SubmitStatus.success);
      expect(cubit.state.user?.fullName, 'Sara Ali');
      expect(cubit.state.user?.phone, '01123456789');
    });

    test('fails when the server is unreachable', () async {
      final cubit = RegisterCubit(repository);

      await cubit.register(
        fullName: 'Sara Ali',
        email: MockAuthRepository.offlineEmail,
        phone: '01123456789',
        governorate: 'giza',
        password: '12345678',
      );

      expect(cubit.state.status, SubmitStatus.failure);
      expect(cubit.state.error?.type, ExceptionType.noInternet);
    });
  });

  group('ForgotPasswordCubit', () {
    test('succeeds for a normal email', () async {
      final cubit = ForgotPasswordCubit(repository);

      await cubit.sendResetLink('ahmed@email.com');

      expect(cubit.state.status, SubmitStatus.success);
    });

    test('fails when the server has an error', () async {
      final cubit = ForgotPasswordCubit(repository);

      await cubit.sendResetLink(MockAuthRepository.errorEmail);

      expect(cubit.state.status, SubmitStatus.failure);
      expect(cubit.state.error?.type, ExceptionType.server);
    });
  });
}
