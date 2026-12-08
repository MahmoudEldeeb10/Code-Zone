import 'dart:convert';

import 'package:code_zone/core/network/app_exception.dart';
import 'package:code_zone/core/storage/local_storage.dart';
import 'package:code_zone/core/utils/phone_format.dart';
import 'package:code_zone/features/auth/data/models/user_model.dart';
import 'package:code_zone/features/auth/presentation/cubit/submit_status.dart';
import 'package:code_zone/features/profile/data/models/app_settings.dart';
import 'package:code_zone/features/profile/data/repositories/mock_profile_repository.dart';
import 'package:code_zone/features/profile/presentation/cubit/change_password_cubit.dart';
import 'package:code_zone/features/profile/presentation/cubit/edit_profile_cubit.dart';
import 'package:code_zone/features/profile/presentation/cubit/settings_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late LocalStorage storage;
  late MockProfileRepository repository;

  final user = UserModel(
    id: '1',
    fullName: 'Ahmed Ali',
    email: 'ahmed@email.com',
    phone: '01012345678',
    governorate: 'cairo',
    joinedAt: DateTime(2025, 7, 1),
  );

  setUp(() async {
    MockProfileRepository.simulateError = false;
    SharedPreferences.setMockInitialValues({});
    storage = LocalStorage(await SharedPreferences.getInstance());
    repository = MockProfileRepository(storage, delay: Duration.zero);
  });

  group('formatPhone', () {
    test('writes an Egyptian number in groups', () {
      expect(formatPhone('01012345678'), '010 1234 5678');
    });

    test('keeps any other text as it is', () {
      expect(formatPhone('12345'), '12345');
    });
  });

  group('MockProfileRepository', () {
    test('updates the details and saves them', () async {
      await storage.saveUserJson(jsonEncode(user.toJson()));

      final updated = await repository.updateProfile(
        fullName: 'Sara Ali',
        phone: '01123456789',
        governorate: 'giza',
      );

      expect(updated.fullName, 'Sara Ali');
      expect(updated.governorate, 'giza');
      expect(updated.email, 'ahmed@email.com'); // Not changed.
      expect(updated.joinedAt, DateTime(2025, 7, 1)); // Not changed.

      final saved = UserModel.fromJson(
        jsonDecode(storage.savedUserJson!) as Map<String, dynamic>,
      );
      expect(saved, updated);
    });

    test('fails when nobody is logged in', () {
      expect(
        repository.updateProfile(
          fullName: 'Sara Ali',
          phone: '01123456789',
          governorate: 'giza',
        ),
        throwsA(isA<AppException>()),
      );
    });

    test('a wrong current password is refused', () {
      expect(
        repository.changePassword(
          currentPassword: MockProfileRepository.wrongPassword,
          newPassword: '12345678',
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

  group('EditProfileCubit', () {
    test('cleans the name and the phone number before saving', () async {
      await storage.saveUserJson(jsonEncode(user.toJson()));
      final cubit = EditProfileCubit(repository);

      await cubit.save(
        fullName: '  Sara Ali  ',
        phone: '٠١١٢٣٤٥٦٧٨٩',
        governorate: 'giza',
      );

      expect(cubit.state.status, SubmitStatus.success);
      expect(cubit.state.user?.fullName, 'Sara Ali');
      expect(cubit.state.user?.phone, '01123456789');

      await cubit.close();
    });

    test('fails when the server is unreachable', () async {
      await storage.saveUserJson(jsonEncode(user.toJson()));
      MockProfileRepository.simulateError = true;
      final cubit = EditProfileCubit(repository);

      await cubit.save(
        fullName: 'Sara Ali',
        phone: '01123456789',
        governorate: 'giza',
      );

      expect(cubit.state.status, SubmitStatus.failure);
      expect(cubit.state.error?.type, ExceptionType.noInternet);

      await cubit.close();
    });
  });

  group('ChangePasswordCubit', () {
    test('succeeds with a normal current password', () async {
      final cubit = ChangePasswordCubit(repository);

      await cubit.changePassword(
        currentPassword: 'old-password',
        newPassword: '12345678',
      );

      expect(cubit.state.status, SubmitStatus.success);

      await cubit.close();
    });

    test('fails with the wrong current password', () async {
      final cubit = ChangePasswordCubit(repository);

      await cubit.changePassword(
        currentPassword: MockProfileRepository.wrongPassword,
        newPassword: '12345678',
      );

      expect(cubit.state.status, SubmitStatus.failure);
      expect(cubit.state.error?.type, ExceptionType.unauthorized);

      await cubit.close();
    });
  });

  group('SettingsCubit', () {
    test('starts with the default settings', () {
      final cubit = SettingsCubit(storage);

      expect(cubit.state.notificationsEnabled, isTrue);
      expect(cubit.state.wifiOnlyDownloads, isTrue);
      expect(cubit.state.videoQuality, VideoQuality.auto);
    });

    test('changes are saved and read back by a new cubit', () async {
      final cubit = SettingsCubit(storage);

      await cubit.setNotifications(false);
      await cubit.setWifiOnly(false);
      await cubit.setVideoQuality(VideoQuality.q720);

      final reopened = SettingsCubit(storage);
      expect(reopened.state.notificationsEnabled, isFalse);
      expect(reopened.state.wifiOnlyDownloads, isFalse);
      expect(reopened.state.videoQuality, VideoQuality.q720);
    });

    test('an unknown saved quality becomes auto', () async {
      await storage.saveVideoQuality('weird-value');

      expect(SettingsCubit(storage).state.videoQuality, VideoQuality.auto);
    });
  });
}
