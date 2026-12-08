import '../../l10n/app_localizations.dart';

/// Form validators. Usage inside a TextFormField:
///   validator: (value) => Validators.email(value, context.l10n)
class Validators {
  Validators._();

  static final RegExp _emailRegex = RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$');

  // Egyptian mobile: 01 + (0, 1, 2 or 5) + 8 digits = 11 digits.
  static final RegExp _phoneRegex = RegExp(r'^01[0125][0-9]{8}$');

  /// Converts Arabic digits (٠١٢٣٤٥٦٧٨٩) to normal digits (0123456789).
  /// Many Arabic keyboards type Arabic digits.
  static String normalizeDigits(String input) {
    const String arabicDigits = '٠١٢٣٤٥٦٧٨٩';
    String result = input;
    for (int i = 0; i < arabicDigits.length; i++) {
      result = result.replaceAll(arabicDigits[i], i.toString());
    }
    return result;
  }

  static String? required(String? value, AppLocalizations l10n) {
    if ((value ?? '').trim().isEmpty) return l10n.validationRequired;
    return null;
  }

  static String? fullName(String? value, AppLocalizations l10n) {
    final String text = (value ?? '').trim();
    if (text.isEmpty) return l10n.validationRequired;
    if (text.length < 3) return l10n.validationNameShort;
    return null;
  }

  static String? email(String? value, AppLocalizations l10n) {
    final String text = (value ?? '').trim();
    if (text.isEmpty) return l10n.validationRequired;
    if (!_emailRegex.hasMatch(text)) return l10n.validationEmail;
    return null;
  }

  static String? phone(String? value, AppLocalizations l10n) {
    final String text = normalizeDigits(value ?? '').replaceAll(' ', '');
    if (text.isEmpty) return l10n.validationRequired;
    if (!_phoneRegex.hasMatch(text)) return l10n.validationPhone;
    return null;
  }

  /// Used when creating an account (minimum 8 characters).
  static String? newPassword(String? value, AppLocalizations l10n) {
    final String text = value ?? '';
    if (text.isEmpty) return l10n.validationRequired;
    if (text.length < 8) return l10n.validationPasswordShort;
    return null;
  }

  /// The "confirm password" field must be the same as the [original].
  static String? confirmPassword(
    String? value,
    String original,
    AppLocalizations l10n,
  ) {
    final String text = value ?? '';
    if (text.isEmpty) return l10n.validationRequired;
    if (text != original) return l10n.validationPasswordMismatch;
    return null;
  }
}
