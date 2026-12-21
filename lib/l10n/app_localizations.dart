import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @adminPanelTitle.
  ///
  /// In ar, this message translates to:
  /// **'لوحة المدرّس'**
  String get adminPanelTitle;

  /// No description provided for @adminNoAccessTitle.
  ///
  /// In ar, this message translates to:
  /// **'هذه الصفحة للمدرّس فقط'**
  String get adminNoAccessTitle;

  /// No description provided for @adminNoAccessMessage.
  ///
  /// In ar, this message translates to:
  /// **'سجّل الدخول بحساب المدرّس لفتح لوحة التحكم.'**
  String get adminNoAccessMessage;

  /// No description provided for @adminNoCoursesTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد كورسات بعد'**
  String get adminNoCoursesTitle;

  /// No description provided for @adminNoCoursesMessage.
  ///
  /// In ar, this message translates to:
  /// **'الكورسات التي تضيفها ستظهر هنا.'**
  String get adminNoCoursesMessage;

  /// No description provided for @adminPublished.
  ///
  /// In ar, this message translates to:
  /// **'منشور'**
  String get adminPublished;

  /// No description provided for @adminDraft.
  ///
  /// In ar, this message translates to:
  /// **'مسودة'**
  String get adminDraft;

  /// No description provided for @adminSaveFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر الحفظ، حاول مرة أخرى.'**
  String get adminSaveFailed;

  /// No description provided for @appName.
  ///
  /// In ar, this message translates to:
  /// **'كود زون'**
  String get appName;

  /// No description provided for @navCourses.
  ///
  /// In ar, this message translates to:
  /// **'الكورسات'**
  String get navCourses;

  /// No description provided for @navMyCourses.
  ///
  /// In ar, this message translates to:
  /// **'كورساتي'**
  String get navMyCourses;

  /// No description provided for @navAccount.
  ///
  /// In ar, this message translates to:
  /// **'الحساب'**
  String get navAccount;

  /// No description provided for @homeGreeting.
  ///
  /// In ar, this message translates to:
  /// **'ماذا ستتعلّم اليوم؟'**
  String get homeGreeting;

  /// No description provided for @settingsDarkMode.
  ///
  /// In ar, this message translates to:
  /// **'الوضع الداكن'**
  String get settingsDarkMode;

  /// No description provided for @settingsLanguage.
  ///
  /// In ar, this message translates to:
  /// **'لغة التطبيق'**
  String get settingsLanguage;

  /// No description provided for @languageArabic.
  ///
  /// In ar, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// No description provided for @languageEnglish.
  ///
  /// In ar, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @comingSoon.
  ///
  /// In ar, this message translates to:
  /// **'قريباً'**
  String get comingSoon;

  /// No description provided for @retry.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get retry;

  /// No description provided for @logout.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get logout;

  /// No description provided for @errorNoInternet.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد اتصال بالإنترنت. تحقق من الشبكة وحاول مرة أخرى.'**
  String get errorNoInternet;

  /// No description provided for @errorTimeout.
  ///
  /// In ar, this message translates to:
  /// **'انتهت مهلة الاتصال. حاول مرة أخرى.'**
  String get errorTimeout;

  /// No description provided for @errorServer.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ في الخادم. حاول لاحقاً.'**
  String get errorServer;

  /// No description provided for @errorUnauthorized.
  ///
  /// In ar, this message translates to:
  /// **'انتهت الجلسة. سجّل الدخول من جديد.'**
  String get errorUnauthorized;

  /// No description provided for @errorUnknown.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ غير متوقع.'**
  String get errorUnknown;

  /// No description provided for @errorInvalidCredentials.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني أو كلمة المرور غير صحيحة.'**
  String get errorInvalidCredentials;

  /// No description provided for @errorEmailInUse.
  ///
  /// In ar, this message translates to:
  /// **'هذا البريد الإلكتروني مسجّل بالفعل. جرّب تسجيل الدخول.'**
  String get errorEmailInUse;

  /// No description provided for @errorTooManyRequests.
  ///
  /// In ar, this message translates to:
  /// **'محاولات كثيرة. حاول مرة أخرى بعد قليل.'**
  String get errorTooManyRequests;

  /// No description provided for @validationRequired.
  ///
  /// In ar, this message translates to:
  /// **'هذا الحقل مطلوب'**
  String get validationRequired;

  /// No description provided for @validationNameShort.
  ///
  /// In ar, this message translates to:
  /// **'اكتب اسمك الكامل'**
  String get validationNameShort;

  /// No description provided for @validationEmail.
  ///
  /// In ar, this message translates to:
  /// **'اكتب بريداً إلكترونياً صحيحاً'**
  String get validationEmail;

  /// No description provided for @validationPhone.
  ///
  /// In ar, this message translates to:
  /// **'اكتب رقم هاتف مصري صحيح من 11 رقماً'**
  String get validationPhone;

  /// No description provided for @validationPasswordShort.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور يجب ألا تقل عن 8 أحرف'**
  String get validationPasswordShort;

  /// No description provided for @validationPasswordMismatch.
  ///
  /// In ar, this message translates to:
  /// **'كلمتا المرور غير متطابقتين'**
  String get validationPasswordMismatch;

  /// No description provided for @fieldEmail.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني'**
  String get fieldEmail;

  /// No description provided for @fieldPassword.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور'**
  String get fieldPassword;

  /// No description provided for @hintEmail.
  ///
  /// In ar, this message translates to:
  /// **'example@email.com'**
  String get hintEmail;

  /// No description provided for @hintPassword.
  ///
  /// In ar, this message translates to:
  /// **'••••••••'**
  String get hintPassword;

  /// No description provided for @loginTagline.
  ///
  /// In ar, this message translates to:
  /// **'كل خطوة، معرفة جديدة.'**
  String get loginTagline;

  /// No description provided for @loginWelcome.
  ///
  /// In ar, this message translates to:
  /// **'أهلاً بعودتك 👋'**
  String get loginWelcome;

  /// No description provided for @loginSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'سجّل دخولك وكمّل رحلتك في التعلّم.'**
  String get loginSubtitle;

  /// No description provided for @forgotPasswordLink.
  ///
  /// In ar, this message translates to:
  /// **'نسيت كلمة المرور؟'**
  String get forgotPasswordLink;

  /// No description provided for @loginButton.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get loginButton;

  /// No description provided for @loginFooterNote.
  ///
  /// In ar, this message translates to:
  /// **'تعلّم بوقتك، وحقّق هدفك على مهلك.'**
  String get loginFooterNote;

  /// No description provided for @loginNewHere.
  ///
  /// In ar, this message translates to:
  /// **'جديد على كود زون؟'**
  String get loginNewHere;

  /// No description provided for @goToRegister.
  ///
  /// In ar, this message translates to:
  /// **'أنشئ حساباً'**
  String get goToRegister;

  /// No description provided for @registerTitle.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ رحلتك معنا'**
  String get registerTitle;

  /// No description provided for @registerSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'حساب واحد يفتح لك أبواب المعرفة.'**
  String get registerSubtitle;

  /// No description provided for @fieldFullName.
  ///
  /// In ar, this message translates to:
  /// **'الاسم بالكامل'**
  String get fieldFullName;

  /// No description provided for @hintFullName.
  ///
  /// In ar, this message translates to:
  /// **'اكتب اسمك بالكامل'**
  String get hintFullName;

  /// No description provided for @fieldPhone.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف'**
  String get fieldPhone;

  /// No description provided for @hintPhone.
  ///
  /// In ar, this message translates to:
  /// **'01xxxxxxxxx'**
  String get hintPhone;

  /// No description provided for @fieldGovernorate.
  ///
  /// In ar, this message translates to:
  /// **'المحافظة'**
  String get fieldGovernorate;

  /// No description provided for @hintGovernorate.
  ///
  /// In ar, this message translates to:
  /// **'اختر محافظتك'**
  String get hintGovernorate;

  /// No description provided for @hintNewPassword.
  ///
  /// In ar, this message translates to:
  /// **'8 أحرف على الأقل'**
  String get hintNewPassword;

  /// No description provided for @registerTerms.
  ///
  /// In ar, this message translates to:
  /// **'بإنشاء حساب، أنت توافق على الشروط وسياسة الخصوصية.'**
  String get registerTerms;

  /// No description provided for @registerButton.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب'**
  String get registerButton;

  /// No description provided for @registerHaveAccount.
  ///
  /// In ar, this message translates to:
  /// **'لديك حساب بالفعل؟'**
  String get registerHaveAccount;

  /// No description provided for @goToLogin.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get goToLogin;

  /// No description provided for @forgotSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'اكتب بريدك الإلكتروني وسنرسل لك رابطاً لإعادة تعيين كلمة المرور.'**
  String get forgotSubtitle;

  /// No description provided for @sendResetLink.
  ///
  /// In ar, this message translates to:
  /// **'إرسال الرابط'**
  String get sendResetLink;

  /// No description provided for @resetSentTitle.
  ///
  /// In ar, this message translates to:
  /// **'تم إرسال الرابط'**
  String get resetSentTitle;

  /// No description provided for @resetSentMessage.
  ///
  /// In ar, this message translates to:
  /// **'لو كان هذا البريد مسجّلاً لدينا، ستصلك رسالة فيها خطوات تغيير كلمة المرور.'**
  String get resetSentMessage;

  /// No description provided for @backToLogin.
  ///
  /// In ar, this message translates to:
  /// **'العودة لتسجيل الدخول'**
  String get backToLogin;

  /// No description provided for @greetingName.
  ///
  /// In ar, this message translates to:
  /// **'أهلاً، {name}'**
  String greetingName(String name);

  /// No description provided for @searchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن كورس أو وحدة'**
  String get searchHint;

  /// No description provided for @categoryAll.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get categoryAll;

  /// No description provided for @categoryBac2.
  ///
  /// In ar, this message translates to:
  /// **'2 بكالوريا'**
  String get categoryBac2;

  /// No description provided for @categoryBac1.
  ///
  /// In ar, this message translates to:
  /// **'1 بكالوريا'**
  String get categoryBac1;

  /// No description provided for @categoryPrep3.
  ///
  /// In ar, this message translates to:
  /// **'3 إعدادي'**
  String get categoryPrep3;

  /// No description provided for @categoryPrep2.
  ///
  /// In ar, this message translates to:
  /// **'2 إعدادي'**
  String get categoryPrep2;

  /// No description provided for @categoryPrep1.
  ///
  /// In ar, this message translates to:
  /// **'1 إعدادي'**
  String get categoryPrep1;

  /// No description provided for @featuredCourses.
  ///
  /// In ar, this message translates to:
  /// **'كورسات مختارة لك'**
  String get featuredCourses;

  /// No description provided for @priceEgp.
  ///
  /// In ar, this message translates to:
  /// **'{price} ج.م'**
  String priceEgp(num price);

  /// No description provided for @lessonsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{لا توجد دروس} =1{درس واحد} =2{درسان} few{{count} دروس} many{{count} درساً} other{{count} درس}}'**
  String lessonsCount(int count);

  /// No description provided for @emptySearchTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد نتائج'**
  String get emptySearchTitle;

  /// No description provided for @emptySearchMessage.
  ///
  /// In ar, this message translates to:
  /// **'جرّب كلمة بحث أو تصنيفاً آخر.'**
  String get emptySearchMessage;

  /// No description provided for @emptyCoursesTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد كورسات حالياً'**
  String get emptyCoursesTitle;

  /// No description provided for @emptyCoursesMessage.
  ///
  /// In ar, this message translates to:
  /// **'سنضيف كورسات جديدة قريباً.'**
  String get emptyCoursesMessage;

  /// No description provided for @loadErrorTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل البيانات'**
  String get loadErrorTitle;

  /// No description provided for @courseDetailsTitle.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل الكورس'**
  String get courseDetailsTitle;

  /// No description provided for @courseWithInstructor.
  ///
  /// In ar, this message translates to:
  /// **'مع {name}'**
  String courseWithInstructor(String name);

  /// No description provided for @courseContent.
  ///
  /// In ar, this message translates to:
  /// **'محتوى الكورس'**
  String get courseContent;

  /// No description provided for @aboutInstructor.
  ///
  /// In ar, this message translates to:
  /// **'عن المدرّس'**
  String get aboutInstructor;

  /// No description provided for @buyButton.
  ///
  /// In ar, this message translates to:
  /// **'اشترِ الكورس بـ {price} ج.م'**
  String buyButton(num price);

  /// No description provided for @continueLearning.
  ///
  /// In ar, this message translates to:
  /// **'متابعة التعلّم'**
  String get continueLearning;

  /// No description provided for @purchasedBadge.
  ///
  /// In ar, this message translates to:
  /// **'تم الشراء'**
  String get purchasedBadge;

  /// No description provided for @purchaseSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم شراء الكورس بنجاح'**
  String get purchaseSuccess;

  /// No description provided for @lessonLockedMessage.
  ///
  /// In ar, this message translates to:
  /// **'اشترِ الكورس لفتح هذا الدرس'**
  String get lessonLockedMessage;

  /// No description provided for @durationMinutes.
  ///
  /// In ar, this message translates to:
  /// **'{minutes, plural, =1{دقيقة} =2{دقيقتان} few{{minutes} دقائق} many{{minutes} دقيقة} other{{minutes} دقيقة}}'**
  String durationMinutes(int minutes);

  /// No description provided for @durationHours.
  ///
  /// In ar, this message translates to:
  /// **'{hours, plural, =1{ساعة} =2{ساعتان} few{{hours} ساعات} many{{hours} ساعة} other{{hours} ساعة}}'**
  String durationHours(int hours);

  /// No description provided for @durationHoursAndMinutes.
  ///
  /// In ar, this message translates to:
  /// **'{hours} و{minutes}'**
  String durationHoursAndMinutes(String hours, String minutes);

  /// No description provided for @lessonNumberOfTotal.
  ///
  /// In ar, this message translates to:
  /// **'الدرس {number} من {total}'**
  String lessonNumberOfTotal(int number, int total);

  /// No description provided for @tabLessons.
  ///
  /// In ar, this message translates to:
  /// **'الدروس'**
  String get tabLessons;

  /// No description provided for @tabAboutLesson.
  ///
  /// In ar, this message translates to:
  /// **'عن الدرس'**
  String get tabAboutLesson;

  /// No description provided for @yourProgress.
  ///
  /// In ar, this message translates to:
  /// **'تقدّمك في الكورس'**
  String get yourProgress;

  /// No description provided for @completedLessonsOfTotal.
  ///
  /// In ar, this message translates to:
  /// **'أكملت {completed} من {total} دروس'**
  String completedLessonsOfTotal(int completed, int total);

  /// No description provided for @percentValue.
  ///
  /// In ar, this message translates to:
  /// **'{value}٪'**
  String percentValue(int value);

  /// No description provided for @videoLoadError.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تشغيل الفيديو'**
  String get videoLoadError;

  /// No description provided for @videoLoadErrorMessage.
  ///
  /// In ar, this message translates to:
  /// **'تأكد من اتصالك بالإنترنت ثم حاول مرة أخرى.'**
  String get videoLoadErrorMessage;

  /// No description provided for @lessonDuration.
  ///
  /// In ar, this message translates to:
  /// **'مدة الدرس'**
  String get lessonDuration;

  /// No description provided for @instructorLabel.
  ///
  /// In ar, this message translates to:
  /// **'المدرّس'**
  String get instructorLabel;

  /// No description provided for @goToCourse.
  ///
  /// In ar, this message translates to:
  /// **'عرض الكورس'**
  String get goToCourse;

  /// No description provided for @lessonLockedTitle.
  ///
  /// In ar, this message translates to:
  /// **'هذا الدرس مقفول'**
  String get lessonLockedTitle;

  /// No description provided for @noLessonsYet.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد دروس بعد'**
  String get noLessonsYet;

  /// No description provided for @myCoursesSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'كل كورساتك، وخطواتك الجاية في مكان واحد.'**
  String get myCoursesSubtitle;

  /// No description provided for @statCoursesPurchased.
  ///
  /// In ar, this message translates to:
  /// **'كورسات اشتريتها'**
  String get statCoursesPurchased;

  /// No description provided for @statLessonsCompleted.
  ///
  /// In ar, this message translates to:
  /// **'دروس مكتملة'**
  String get statLessonsCompleted;

  /// No description provided for @completedOfTotal.
  ///
  /// In ar, this message translates to:
  /// **'{completed} من {total}'**
  String completedOfTotal(int completed, int total);

  /// No description provided for @yourCurrentCourses.
  ///
  /// In ar, this message translates to:
  /// **'كورساتك الحالية'**
  String get yourCurrentCourses;

  /// No description provided for @lifetimeAccess.
  ///
  /// In ar, this message translates to:
  /// **'وصول دائم بعد الشراء'**
  String get lifetimeAccess;

  /// No description provided for @lessonsWaiting.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{درس واحد في الانتظار} =2{درسان في الانتظار} few{{count} دروس في الانتظار} many{{count} درساً في الانتظار} other{{count} درس في الانتظار}}'**
  String lessonsWaiting(int count);

  /// No description provided for @notStartedYet.
  ///
  /// In ar, this message translates to:
  /// **'لم تبدأ بعد'**
  String get notStartedYet;

  /// No description provided for @allLessonsCompleted.
  ///
  /// In ar, this message translates to:
  /// **'أكملت كل الدروس'**
  String get allLessonsCompleted;

  /// No description provided for @startFirstLesson.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ أول درس'**
  String get startFirstLesson;

  /// No description provided for @reviewCourse.
  ///
  /// In ar, this message translates to:
  /// **'مراجعة الكورس'**
  String get reviewCourse;

  /// No description provided for @myCoursesFooter.
  ///
  /// In ar, this message translates to:
  /// **'تقدر تتابع كورساتك في أي وقت ومن أي مكان.'**
  String get myCoursesFooter;

  /// No description provided for @noCoursesTitle.
  ///
  /// In ar, this message translates to:
  /// **'لسه ماشتريتش أي كورس'**
  String get noCoursesTitle;

  /// No description provided for @noCoursesMessage.
  ///
  /// In ar, this message translates to:
  /// **'اشترِ كورس وابدأ رحلتك، وسيظهر تقدّمك هنا.'**
  String get noCoursesMessage;

  /// No description provided for @browseCourses.
  ///
  /// In ar, this message translates to:
  /// **'تصفّح الكورسات'**
  String get browseCourses;

  /// No description provided for @editProfile.
  ///
  /// In ar, this message translates to:
  /// **'تعديل'**
  String get editProfile;

  /// No description provided for @memberSince.
  ///
  /// In ar, this message translates to:
  /// **'حساب طالب • عضو منذ {date}'**
  String memberSince(DateTime date);

  /// No description provided for @preferencesSection.
  ///
  /// In ar, this message translates to:
  /// **'تفضيلات التطبيق والتعلّم'**
  String get preferencesSection;

  /// No description provided for @lessonNotifications.
  ///
  /// In ar, this message translates to:
  /// **'إشعارات الدروس'**
  String get lessonNotifications;

  /// No description provided for @wifiOnlyDownloads.
  ///
  /// In ar, this message translates to:
  /// **'التنزيل عبر Wi-Fi فقط'**
  String get wifiOnlyDownloads;

  /// No description provided for @defaultVideoQuality.
  ///
  /// In ar, this message translates to:
  /// **'جودة الفيديو الافتراضية'**
  String get defaultVideoQuality;

  /// No description provided for @qualityAuto.
  ///
  /// In ar, this message translates to:
  /// **'تلقائي'**
  String get qualityAuto;

  /// No description provided for @quality1080.
  ///
  /// In ar, this message translates to:
  /// **'1080p'**
  String get quality1080;

  /// No description provided for @quality720.
  ///
  /// In ar, this message translates to:
  /// **'720p'**
  String get quality720;

  /// No description provided for @quality480.
  ///
  /// In ar, this message translates to:
  /// **'480p'**
  String get quality480;

  /// No description provided for @quality360.
  ///
  /// In ar, this message translates to:
  /// **'360p'**
  String get quality360;

  /// No description provided for @changePassword.
  ///
  /// In ar, this message translates to:
  /// **'تغيير كلمة المرور'**
  String get changePassword;

  /// No description provided for @helpSupport.
  ///
  /// In ar, this message translates to:
  /// **'المساعدة والدعم'**
  String get helpSupport;

  /// No description provided for @privacyPolicy.
  ///
  /// In ar, this message translates to:
  /// **'سياسة الخصوصية'**
  String get privacyPolicy;

  /// No description provided for @cancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get cancel;

  /// No description provided for @logoutConfirmMessage.
  ///
  /// In ar, this message translates to:
  /// **'هل تريد تسجيل الخروج من حسابك؟'**
  String get logoutConfirmMessage;

  /// No description provided for @chooseLanguage.
  ///
  /// In ar, this message translates to:
  /// **'اختر اللغة'**
  String get chooseLanguage;

  /// No description provided for @chooseQuality.
  ///
  /// In ar, this message translates to:
  /// **'اختر الجودة'**
  String get chooseQuality;

  /// No description provided for @editProfileTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعديل الملف الشخصي'**
  String get editProfileTitle;

  /// No description provided for @saveChanges.
  ///
  /// In ar, this message translates to:
  /// **'حفظ التغييرات'**
  String get saveChanges;

  /// No description provided for @profileUpdated.
  ///
  /// In ar, this message translates to:
  /// **'تم تحديث بياناتك'**
  String get profileUpdated;

  /// No description provided for @changePasswordSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'اختر كلمة مرور قوية لا تقل عن 8 أحرف.'**
  String get changePasswordSubtitle;

  /// No description provided for @fieldCurrentPassword.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور الحالية'**
  String get fieldCurrentPassword;

  /// No description provided for @fieldNewPassword.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور الجديدة'**
  String get fieldNewPassword;

  /// No description provided for @fieldConfirmPassword.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد كلمة المرور الجديدة'**
  String get fieldConfirmPassword;

  /// No description provided for @passwordChanged.
  ///
  /// In ar, this message translates to:
  /// **'تم تغيير كلمة المرور'**
  String get passwordChanged;

  /// No description provided for @errorWrongCurrentPassword.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور الحالية غير صحيحة.'**
  String get errorWrongCurrentPassword;

  /// No description provided for @helpFaqTitle.
  ///
  /// In ar, this message translates to:
  /// **'أسئلة شائعة'**
  String get helpFaqTitle;

  /// No description provided for @helpContactTitle.
  ///
  /// In ar, this message translates to:
  /// **'تواصل معنا'**
  String get helpContactTitle;

  /// No description provided for @helpContactHint.
  ///
  /// In ar, this message translates to:
  /// **'اضغط على أي وسيلة لنسخها.'**
  String get helpContactHint;

  /// No description provided for @copiedMessage.
  ///
  /// In ar, this message translates to:
  /// **'تم النسخ'**
  String get copiedMessage;

  /// No description provided for @faq1Question.
  ///
  /// In ar, this message translates to:
  /// **'كيف أشتري كورس؟'**
  String get faq1Question;

  /// No description provided for @faq1Answer.
  ///
  /// In ar, this message translates to:
  /// **'افتح الكورس من تاب الكورسات، ثم اضغط «اشترِ الكورس» في صفحة التفاصيل.'**
  String get faq1Answer;

  /// No description provided for @faq2Question.
  ///
  /// In ar, this message translates to:
  /// **'هل يفضل الكورس متاحاً بعد الشراء؟'**
  String get faq2Question;

  /// No description provided for @faq2Answer.
  ///
  /// In ar, this message translates to:
  /// **'أيوه، بتدفع مرة واحدة بس لكل كورس، وبيفضل متاح لك دايماً من غير تجديد، وتقدّمك يفضل محفوظاً.'**
  String get faq2Answer;

  /// No description provided for @faq3Question.
  ///
  /// In ar, this message translates to:
  /// **'الفيديو لا يعمل، ماذا أفعل؟'**
  String get faq3Question;

  /// No description provided for @faq3Answer.
  ///
  /// In ar, this message translates to:
  /// **'تأكد من اتصالك بالإنترنت ثم اضغط «إعادة المحاولة» في شاشة الفيديو.'**
  String get faq3Answer;

  /// No description provided for @faq4Question.
  ///
  /// In ar, this message translates to:
  /// **'كيف أغيّر لغة التطبيق؟'**
  String get faq4Question;

  /// No description provided for @faq4Answer.
  ///
  /// In ar, this message translates to:
  /// **'من تاب الحساب، اضغط على «لغة التطبيق» واختر العربية أو English.'**
  String get faq4Answer;

  /// No description provided for @privacyIntro.
  ///
  /// In ar, this message translates to:
  /// **'نهتم بخصوصيتك. توضّح هذه الصفحة باختصار كيف نتعامل مع بياناتك.'**
  String get privacyIntro;

  /// No description provided for @privacyDataTitle.
  ///
  /// In ar, this message translates to:
  /// **'البيانات التي نجمعها'**
  String get privacyDataTitle;

  /// No description provided for @privacyDataBody.
  ///
  /// In ar, this message translates to:
  /// **'نجمع اسمك وبريدك الإلكتروني ورقم هاتفك ومحافظتك لإنشاء حسابك، وتقدّمك في الدروس لنعرضه لك.'**
  String get privacyDataBody;

  /// No description provided for @privacyUseTitle.
  ///
  /// In ar, this message translates to:
  /// **'كيف نستخدم بياناتك'**
  String get privacyUseTitle;

  /// No description provided for @privacyUseBody.
  ///
  /// In ar, this message translates to:
  /// **'نستخدم بياناتك لتشغيل حسابك وعرض تقدّمك وتحسين تجربة التعلّم.'**
  String get privacyUseBody;

  /// No description provided for @privacyChoicesTitle.
  ///
  /// In ar, this message translates to:
  /// **'اختياراتك'**
  String get privacyChoicesTitle;

  /// No description provided for @privacyChoicesBody.
  ///
  /// In ar, this message translates to:
  /// **'تقدر تعدّل بياناتك من صفحة الحساب، وتتواصل معنا لأي استفسار عن بياناتك.'**
  String get privacyChoicesBody;

  /// No description provided for @governorateCairo.
  ///
  /// In ar, this message translates to:
  /// **'القاهرة'**
  String get governorateCairo;

  /// No description provided for @governorateGiza.
  ///
  /// In ar, this message translates to:
  /// **'الجيزة'**
  String get governorateGiza;

  /// No description provided for @governorateAlexandria.
  ///
  /// In ar, this message translates to:
  /// **'الإسكندرية'**
  String get governorateAlexandria;

  /// No description provided for @governorateQalyubia.
  ///
  /// In ar, this message translates to:
  /// **'القليوبية'**
  String get governorateQalyubia;

  /// No description provided for @governoratePortSaid.
  ///
  /// In ar, this message translates to:
  /// **'بورسعيد'**
  String get governoratePortSaid;

  /// No description provided for @governorateSuez.
  ///
  /// In ar, this message translates to:
  /// **'السويس'**
  String get governorateSuez;

  /// No description provided for @governorateDakahlia.
  ///
  /// In ar, this message translates to:
  /// **'الدقهلية'**
  String get governorateDakahlia;

  /// No description provided for @governorateSharqia.
  ///
  /// In ar, this message translates to:
  /// **'الشرقية'**
  String get governorateSharqia;

  /// No description provided for @governorateGharbia.
  ///
  /// In ar, this message translates to:
  /// **'الغربية'**
  String get governorateGharbia;

  /// No description provided for @governorateMonufia.
  ///
  /// In ar, this message translates to:
  /// **'المنوفية'**
  String get governorateMonufia;

  /// No description provided for @governorateBeheira.
  ///
  /// In ar, this message translates to:
  /// **'البحيرة'**
  String get governorateBeheira;

  /// No description provided for @governorateKafrElSheikh.
  ///
  /// In ar, this message translates to:
  /// **'كفر الشيخ'**
  String get governorateKafrElSheikh;

  /// No description provided for @governorateDamietta.
  ///
  /// In ar, this message translates to:
  /// **'دمياط'**
  String get governorateDamietta;

  /// No description provided for @governorateIsmailia.
  ///
  /// In ar, this message translates to:
  /// **'الإسماعيلية'**
  String get governorateIsmailia;

  /// No description provided for @governorateFayoum.
  ///
  /// In ar, this message translates to:
  /// **'الفيوم'**
  String get governorateFayoum;

  /// No description provided for @governorateBeniSuef.
  ///
  /// In ar, this message translates to:
  /// **'بني سويف'**
  String get governorateBeniSuef;

  /// No description provided for @governorateMinya.
  ///
  /// In ar, this message translates to:
  /// **'المنيا'**
  String get governorateMinya;

  /// No description provided for @governorateAssiut.
  ///
  /// In ar, this message translates to:
  /// **'أسيوط'**
  String get governorateAssiut;

  /// No description provided for @governorateSohag.
  ///
  /// In ar, this message translates to:
  /// **'سوهاج'**
  String get governorateSohag;

  /// No description provided for @governorateQena.
  ///
  /// In ar, this message translates to:
  /// **'قنا'**
  String get governorateQena;

  /// No description provided for @governorateLuxor.
  ///
  /// In ar, this message translates to:
  /// **'الأقصر'**
  String get governorateLuxor;

  /// No description provided for @governorateAswan.
  ///
  /// In ar, this message translates to:
  /// **'أسوان'**
  String get governorateAswan;

  /// No description provided for @governorateRedSea.
  ///
  /// In ar, this message translates to:
  /// **'البحر الأحمر'**
  String get governorateRedSea;

  /// No description provided for @governorateNewValley.
  ///
  /// In ar, this message translates to:
  /// **'الوادي الجديد'**
  String get governorateNewValley;

  /// No description provided for @governorateMatrouh.
  ///
  /// In ar, this message translates to:
  /// **'مطروح'**
  String get governorateMatrouh;

  /// No description provided for @governorateNorthSinai.
  ///
  /// In ar, this message translates to:
  /// **'شمال سيناء'**
  String get governorateNorthSinai;

  /// No description provided for @governorateSouthSinai.
  ///
  /// In ar, this message translates to:
  /// **'جنوب سيناء'**
  String get governorateSouthSinai;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
