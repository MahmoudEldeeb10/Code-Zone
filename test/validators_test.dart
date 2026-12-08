import 'package:code_zone/core/utils/validators.dart';
import 'package:code_zone/l10n/app_localizations_en.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final l10n = AppLocalizationsEn();

  group('Validators.email', () {
    test('rejects empty text', () {
      expect(Validators.email('', l10n), isNotNull);
    });

    test('rejects invalid emails', () {
      expect(Validators.email('abc', l10n), isNotNull);
      expect(Validators.email('abc@', l10n), isNotNull);
    });

    test('accepts a valid email', () {
      expect(Validators.email('ahmed.mohamed@email.com', l10n), isNull);
    });
  });

  group('Validators.phone', () {
    test('accepts a valid Egyptian number', () {
      expect(Validators.phone('01012345678', l10n), isNull);
    });

    test('accepts a number typed with Arabic digits', () {
      expect(Validators.phone('٠١٠١٢٣٤٥٦٧٨', l10n), isNull);
    });

    test('rejects short or wrong-prefix numbers', () {
      expect(Validators.phone('12345', l10n), isNotNull);
      expect(Validators.phone('02012345678', l10n), isNotNull);
    });
  });

  group('Validators.normalizeDigits', () {
    test('converts Arabic digits and keeps everything else', () {
      expect(Validators.normalizeDigits('٠١٢٣٤٥٦٧٨٩'), '0123456789');
      expect(Validators.normalizeDigits('01 abc'), '01 abc');
    });
  });

  group('Validators.newPassword', () {
    test('rejects less than 8 characters', () {
      expect(Validators.newPassword('1234567', l10n), isNotNull);
    });

    test('accepts 8 characters or more', () {
      expect(Validators.newPassword('12345678', l10n), isNull);
    });
  });

  group('Validators.confirmPassword', () {
    test('rejects an empty value', () {
      expect(Validators.confirmPassword('', '12345678', l10n), isNotNull);
    });

    test('rejects a different password', () {
      expect(
        Validators.confirmPassword('12345679', '12345678', l10n),
        isNotNull,
      );
    });

    test('accepts the same password', () {
      expect(Validators.confirmPassword('12345678', '12345678', l10n), isNull);
    });
  });

  group('Validators.fullName', () {
    test('rejects very short names', () {
      expect(Validators.fullName('Al', l10n), isNotNull);
    });

    test('accepts a normal name', () {
      expect(Validators.fullName('Ahmed Ali', l10n), isNull);
    });
  });
}
