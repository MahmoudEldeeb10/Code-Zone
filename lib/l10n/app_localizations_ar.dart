// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'كود زون';

  @override
  String get navCourses => 'الكورسات';

  @override
  String get navMyCourses => 'اشتراكاتي';

  @override
  String get navAccount => 'الحساب';

  @override
  String get homeGreeting => 'ماذا ستتعلّم اليوم؟';

  @override
  String get settingsDarkMode => 'الوضع الداكن';

  @override
  String get settingsLanguage => 'لغة التطبيق';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get comingSoon => 'قريباً';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get errorNoInternet =>
      'لا يوجد اتصال بالإنترنت. تحقق من الشبكة وحاول مرة أخرى.';

  @override
  String get errorTimeout => 'انتهت مهلة الاتصال. حاول مرة أخرى.';

  @override
  String get errorServer => 'حدث خطأ في الخادم. حاول لاحقاً.';

  @override
  String get errorUnauthorized => 'انتهت الجلسة. سجّل الدخول من جديد.';

  @override
  String get errorUnknown => 'حدث خطأ غير متوقع.';

  @override
  String get errorInvalidCredentials =>
      'البريد الإلكتروني أو كلمة المرور غير صحيحة.';

  @override
  String get validationRequired => 'هذا الحقل مطلوب';

  @override
  String get validationNameShort => 'اكتب اسمك الكامل';

  @override
  String get validationEmail => 'اكتب بريداً إلكترونياً صحيحاً';

  @override
  String get validationPhone => 'اكتب رقم هاتف مصري صحيح من 11 رقماً';

  @override
  String get validationPasswordShort => 'كلمة المرور يجب ألا تقل عن 8 أحرف';

  @override
  String get fieldEmail => 'البريد الإلكتروني';

  @override
  String get fieldPassword => 'كلمة المرور';

  @override
  String get hintEmail => 'example@email.com';

  @override
  String get hintPassword => '••••••••';

  @override
  String get loginTagline => 'كل خطوة، معرفة جديدة.';

  @override
  String get loginWelcome => 'أهلاً بعودتك 👋';

  @override
  String get loginSubtitle => 'سجّل دخولك وكمّل رحلتك في التعلّم.';

  @override
  String get forgotPasswordLink => 'نسيت كلمة المرور؟';

  @override
  String get loginButton => 'تسجيل الدخول';

  @override
  String get loginFooterNote => 'تعلّم بوقتك، وحقّق هدفك على مهلك.';

  @override
  String get loginNewHere => 'جديد على كود زون؟';

  @override
  String get goToRegister => 'أنشئ حساباً';
}
