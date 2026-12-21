// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get adminPanelTitle => 'لوحة المدرّس';

  @override
  String get adminNoAccessTitle => 'هذه الصفحة للمدرّس فقط';

  @override
  String get adminNoAccessMessage =>
      'سجّل الدخول بحساب المدرّس لفتح لوحة التحكم.';

  @override
  String get adminNoCoursesTitle => 'لا توجد كورسات بعد';

  @override
  String get adminNoCoursesMessage => 'الكورسات التي تضيفها ستظهر هنا.';

  @override
  String get adminPublished => 'منشور';

  @override
  String get adminDraft => 'مسودة';

  @override
  String get adminSaveFailed => 'تعذّر الحفظ، حاول مرة أخرى.';

  @override
  String get appName => 'كود زون';

  @override
  String get navCourses => 'الكورسات';

  @override
  String get navMyCourses => 'كورساتي';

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
  String get errorEmailInUse =>
      'هذا البريد الإلكتروني مسجّل بالفعل. جرّب تسجيل الدخول.';

  @override
  String get errorTooManyRequests => 'محاولات كثيرة. حاول مرة أخرى بعد قليل.';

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
  String get validationPasswordMismatch => 'كلمتا المرور غير متطابقتين';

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

  @override
  String get registerTitle => 'ابدأ رحلتك معنا';

  @override
  String get registerSubtitle => 'حساب واحد يفتح لك أبواب المعرفة.';

  @override
  String get fieldFullName => 'الاسم بالكامل';

  @override
  String get hintFullName => 'اكتب اسمك بالكامل';

  @override
  String get fieldPhone => 'رقم الهاتف';

  @override
  String get hintPhone => '01xxxxxxxxx';

  @override
  String get fieldGovernorate => 'المحافظة';

  @override
  String get hintGovernorate => 'اختر محافظتك';

  @override
  String get hintNewPassword => '8 أحرف على الأقل';

  @override
  String get registerTerms =>
      'بإنشاء حساب، أنت توافق على الشروط وسياسة الخصوصية.';

  @override
  String get registerButton => 'إنشاء حساب';

  @override
  String get registerHaveAccount => 'لديك حساب بالفعل؟';

  @override
  String get goToLogin => 'تسجيل الدخول';

  @override
  String get forgotSubtitle =>
      'اكتب بريدك الإلكتروني وسنرسل لك رابطاً لإعادة تعيين كلمة المرور.';

  @override
  String get sendResetLink => 'إرسال الرابط';

  @override
  String get resetSentTitle => 'تم إرسال الرابط';

  @override
  String get resetSentMessage =>
      'لو كان هذا البريد مسجّلاً لدينا، ستصلك رسالة فيها خطوات تغيير كلمة المرور.';

  @override
  String get backToLogin => 'العودة لتسجيل الدخول';

  @override
  String greetingName(String name) {
    return 'أهلاً، $name';
  }

  @override
  String get searchHint => 'ابحث عن كورس أو وحدة';

  @override
  String get categoryAll => 'الكل';

  @override
  String get categoryBac2 => '2 بكالوريا';

  @override
  String get categoryBac1 => '1 بكالوريا';

  @override
  String get categoryPrep3 => '3 إعدادي';

  @override
  String get categoryPrep2 => '2 إعدادي';

  @override
  String get categoryPrep1 => '1 إعدادي';

  @override
  String get featuredCourses => 'كورسات مختارة لك';

  @override
  String priceEgp(num price) {
    final intl.NumberFormat priceNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String priceString = priceNumberFormat.format(price);

    return '$priceString ج.م';
  }

  @override
  String lessonsCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString درس',
      many: '$countString درساً',
      few: '$countString دروس',
      two: 'درسان',
      one: 'درس واحد',
      zero: 'لا توجد دروس',
    );
    return '$_temp0';
  }

  @override
  String get emptySearchTitle => 'لا توجد نتائج';

  @override
  String get emptySearchMessage => 'جرّب كلمة بحث أو تصنيفاً آخر.';

  @override
  String get emptyCoursesTitle => 'لا توجد كورسات حالياً';

  @override
  String get emptyCoursesMessage => 'سنضيف كورسات جديدة قريباً.';

  @override
  String get loadErrorTitle => 'تعذّر تحميل البيانات';

  @override
  String get courseDetailsTitle => 'تفاصيل الكورس';

  @override
  String courseWithInstructor(String name) {
    return 'مع $name';
  }

  @override
  String get courseContent => 'محتوى الكورس';

  @override
  String get aboutInstructor => 'عن المدرّس';

  @override
  String buyButton(num price) {
    final intl.NumberFormat priceNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String priceString = priceNumberFormat.format(price);

    return 'اشترِ الكورس بـ $priceString ج.م';
  }

  @override
  String get continueLearning => 'متابعة التعلّم';

  @override
  String get purchasedBadge => 'تم الشراء';

  @override
  String get purchaseSuccess => 'تم شراء الكورس بنجاح';

  @override
  String get lessonLockedMessage => 'اشترِ الكورس لفتح هذا الدرس';

  @override
  String durationMinutes(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString دقيقة',
      many: '$minutesString دقيقة',
      few: '$minutesString دقائق',
      two: 'دقيقتان',
      one: 'دقيقة',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int hours) {
    final intl.NumberFormat hoursNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);

    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hoursString ساعة',
      many: '$hoursString ساعة',
      few: '$hoursString ساعات',
      two: 'ساعتان',
      one: 'ساعة',
    );
    return '$_temp0';
  }

  @override
  String durationHoursAndMinutes(String hours, String minutes) {
    return '$hours و$minutes';
  }

  @override
  String lessonNumberOfTotal(int number, int total) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'الدرس $numberString من $totalString';
  }

  @override
  String get tabLessons => 'الدروس';

  @override
  String get tabAboutLesson => 'عن الدرس';

  @override
  String get yourProgress => 'تقدّمك في الكورس';

  @override
  String completedLessonsOfTotal(int completed, int total) {
    final intl.NumberFormat completedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'أكملت $completedString من $totalString دروس';
  }

  @override
  String percentValue(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    return '$valueString٪';
  }

  @override
  String get videoLoadError => 'تعذّر تشغيل الفيديو';

  @override
  String get videoLoadErrorMessage =>
      'تأكد من اتصالك بالإنترنت ثم حاول مرة أخرى.';

  @override
  String get lessonDuration => 'مدة الدرس';

  @override
  String get instructorLabel => 'المدرّس';

  @override
  String get goToCourse => 'عرض الكورس';

  @override
  String get lessonLockedTitle => 'هذا الدرس مقفول';

  @override
  String get noLessonsYet => 'لا توجد دروس بعد';

  @override
  String get myCoursesSubtitle => 'كل كورساتك، وخطواتك الجاية في مكان واحد.';

  @override
  String get statCoursesPurchased => 'كورسات اشتريتها';

  @override
  String get statLessonsCompleted => 'دروس مكتملة';

  @override
  String completedOfTotal(int completed, int total) {
    final intl.NumberFormat completedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$completedString من $totalString';
  }

  @override
  String get yourCurrentCourses => 'كورساتك الحالية';

  @override
  String get lifetimeAccess => 'وصول دائم بعد الشراء';

  @override
  String lessonsWaiting(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString درس في الانتظار',
      many: '$countString درساً في الانتظار',
      few: '$countString دروس في الانتظار',
      two: 'درسان في الانتظار',
      one: 'درس واحد في الانتظار',
    );
    return '$_temp0';
  }

  @override
  String get notStartedYet => 'لم تبدأ بعد';

  @override
  String get allLessonsCompleted => 'أكملت كل الدروس';

  @override
  String get startFirstLesson => 'ابدأ أول درس';

  @override
  String get reviewCourse => 'مراجعة الكورس';

  @override
  String get myCoursesFooter => 'تقدر تتابع كورساتك في أي وقت ومن أي مكان.';

  @override
  String get noCoursesTitle => 'لسه ماشتريتش أي كورس';

  @override
  String get noCoursesMessage => 'اشترِ كورس وابدأ رحلتك، وسيظهر تقدّمك هنا.';

  @override
  String get browseCourses => 'تصفّح الكورسات';

  @override
  String get editProfile => 'تعديل';

  @override
  String memberSince(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMM(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'حساب طالب • عضو منذ $dateString';
  }

  @override
  String get preferencesSection => 'تفضيلات التطبيق والتعلّم';

  @override
  String get lessonNotifications => 'إشعارات الدروس';

  @override
  String get wifiOnlyDownloads => 'التنزيل عبر Wi-Fi فقط';

  @override
  String get defaultVideoQuality => 'جودة الفيديو الافتراضية';

  @override
  String get qualityAuto => 'تلقائي';

  @override
  String get quality1080 => '1080p';

  @override
  String get quality720 => '720p';

  @override
  String get quality480 => '480p';

  @override
  String get quality360 => '360p';

  @override
  String get changePassword => 'تغيير كلمة المرور';

  @override
  String get helpSupport => 'المساعدة والدعم';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get cancel => 'إلغاء';

  @override
  String get logoutConfirmMessage => 'هل تريد تسجيل الخروج من حسابك؟';

  @override
  String get chooseLanguage => 'اختر اللغة';

  @override
  String get chooseQuality => 'اختر الجودة';

  @override
  String get editProfileTitle => 'تعديل الملف الشخصي';

  @override
  String get saveChanges => 'حفظ التغييرات';

  @override
  String get profileUpdated => 'تم تحديث بياناتك';

  @override
  String get changePasswordSubtitle => 'اختر كلمة مرور قوية لا تقل عن 8 أحرف.';

  @override
  String get fieldCurrentPassword => 'كلمة المرور الحالية';

  @override
  String get fieldNewPassword => 'كلمة المرور الجديدة';

  @override
  String get fieldConfirmPassword => 'تأكيد كلمة المرور الجديدة';

  @override
  String get passwordChanged => 'تم تغيير كلمة المرور';

  @override
  String get errorWrongCurrentPassword => 'كلمة المرور الحالية غير صحيحة.';

  @override
  String get helpFaqTitle => 'أسئلة شائعة';

  @override
  String get helpContactTitle => 'تواصل معنا';

  @override
  String get helpContactHint => 'اضغط على أي وسيلة لنسخها.';

  @override
  String get copiedMessage => 'تم النسخ';

  @override
  String get faq1Question => 'كيف أشتري كورس؟';

  @override
  String get faq1Answer =>
      'افتح الكورس من تاب الكورسات، ثم اضغط «اشترِ الكورس» في صفحة التفاصيل.';

  @override
  String get faq2Question => 'هل يفضل الكورس متاحاً بعد الشراء؟';

  @override
  String get faq2Answer =>
      'أيوه، بتدفع مرة واحدة بس لكل كورس، وبيفضل متاح لك دايماً من غير تجديد، وتقدّمك يفضل محفوظاً.';

  @override
  String get faq3Question => 'الفيديو لا يعمل، ماذا أفعل؟';

  @override
  String get faq3Answer =>
      'تأكد من اتصالك بالإنترنت ثم اضغط «إعادة المحاولة» في شاشة الفيديو.';

  @override
  String get faq4Question => 'كيف أغيّر لغة التطبيق؟';

  @override
  String get faq4Answer =>
      'من تاب الحساب، اضغط على «لغة التطبيق» واختر العربية أو English.';

  @override
  String get privacyIntro =>
      'نهتم بخصوصيتك. توضّح هذه الصفحة باختصار كيف نتعامل مع بياناتك.';

  @override
  String get privacyDataTitle => 'البيانات التي نجمعها';

  @override
  String get privacyDataBody =>
      'نجمع اسمك وبريدك الإلكتروني ورقم هاتفك ومحافظتك لإنشاء حسابك، وتقدّمك في الدروس لنعرضه لك.';

  @override
  String get privacyUseTitle => 'كيف نستخدم بياناتك';

  @override
  String get privacyUseBody =>
      'نستخدم بياناتك لتشغيل حسابك وعرض تقدّمك وتحسين تجربة التعلّم.';

  @override
  String get privacyChoicesTitle => 'اختياراتك';

  @override
  String get privacyChoicesBody =>
      'تقدر تعدّل بياناتك من صفحة الحساب، وتتواصل معنا لأي استفسار عن بياناتك.';

  @override
  String get governorateCairo => 'القاهرة';

  @override
  String get governorateGiza => 'الجيزة';

  @override
  String get governorateAlexandria => 'الإسكندرية';

  @override
  String get governorateQalyubia => 'القليوبية';

  @override
  String get governoratePortSaid => 'بورسعيد';

  @override
  String get governorateSuez => 'السويس';

  @override
  String get governorateDakahlia => 'الدقهلية';

  @override
  String get governorateSharqia => 'الشرقية';

  @override
  String get governorateGharbia => 'الغربية';

  @override
  String get governorateMonufia => 'المنوفية';

  @override
  String get governorateBeheira => 'البحيرة';

  @override
  String get governorateKafrElSheikh => 'كفر الشيخ';

  @override
  String get governorateDamietta => 'دمياط';

  @override
  String get governorateIsmailia => 'الإسماعيلية';

  @override
  String get governorateFayoum => 'الفيوم';

  @override
  String get governorateBeniSuef => 'بني سويف';

  @override
  String get governorateMinya => 'المنيا';

  @override
  String get governorateAssiut => 'أسيوط';

  @override
  String get governorateSohag => 'سوهاج';

  @override
  String get governorateQena => 'قنا';

  @override
  String get governorateLuxor => 'الأقصر';

  @override
  String get governorateAswan => 'أسوان';

  @override
  String get governorateRedSea => 'البحر الأحمر';

  @override
  String get governorateNewValley => 'الوادي الجديد';

  @override
  String get governorateMatrouh => 'مطروح';

  @override
  String get governorateNorthSinai => 'شمال سيناء';

  @override
  String get governorateSouthSinai => 'جنوب سيناء';
}
