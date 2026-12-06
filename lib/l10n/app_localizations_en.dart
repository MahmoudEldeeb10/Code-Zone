// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Code Zone';

  @override
  String get navCourses => 'Courses';

  @override
  String get navMyCourses => 'My courses';

  @override
  String get navAccount => 'Account';

  @override
  String get homeGreeting => 'What will you learn today?';

  @override
  String get settingsDarkMode => 'Dark mode';

  @override
  String get settingsLanguage => 'App language';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get retry => 'Try again';

  @override
  String get logout => 'Log out';

  @override
  String get errorNoInternet =>
      'No internet connection. Check your network and try again.';

  @override
  String get errorTimeout => 'The connection timed out. Please try again.';

  @override
  String get errorServer => 'A server error occurred. Please try later.';

  @override
  String get errorUnauthorized =>
      'Your session has expired. Please log in again.';

  @override
  String get errorUnknown => 'An unexpected error occurred.';

  @override
  String get errorInvalidCredentials => 'Incorrect email or password.';

  @override
  String get validationRequired => 'This field is required';

  @override
  String get validationNameShort => 'Enter your full name';

  @override
  String get validationEmail => 'Enter a valid email address';

  @override
  String get validationPhone => 'Enter a valid 11-digit Egyptian phone number';

  @override
  String get validationPasswordShort =>
      'Password must be at least 8 characters';

  @override
  String get fieldEmail => 'Email';

  @override
  String get fieldPassword => 'Password';

  @override
  String get hintEmail => 'example@email.com';

  @override
  String get hintPassword => '••••••••';

  @override
  String get loginTagline => 'Every step, new knowledge.';

  @override
  String get loginWelcome => 'Welcome back 👋';

  @override
  String get loginSubtitle => 'Log in and continue your learning journey.';

  @override
  String get forgotPasswordLink => 'Forgot password?';

  @override
  String get loginButton => 'Log in';

  @override
  String get loginFooterNote => 'Learn at your own pace and reach your goals.';

  @override
  String get loginNewHere => 'New to Code Zone?';

  @override
  String get goToRegister => 'Create an account';
}
