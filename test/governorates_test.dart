import 'package:code_zone/core/localization/governorates.dart';
import 'package:code_zone/l10n/app_localizations_ar.dart';
import 'package:code_zone/l10n/app_localizations_en.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('there are 27 governorates', () {
    expect(governorateKeys.length, 27);
  });

  test('every governorate key has an Arabic and an English name', () {
    final ar = AppLocalizationsAr();
    final en = AppLocalizationsEn();

    for (final String key in governorateKeys) {
      // If a key is missing in the switch, the key itself is returned.
      expect(ar.governorateName(key), isNot(key), reason: 'Arabic: $key');
      expect(en.governorateName(key), isNot(key), reason: 'English: $key');
    }
  });
}
