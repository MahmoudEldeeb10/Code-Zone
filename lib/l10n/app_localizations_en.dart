// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get adminPanelTitle => 'Teacher panel';

  @override
  String get adminNoAccessTitle => 'This page is for the teacher only';

  @override
  String get adminNoAccessMessage =>
      'Log in with the teacher account to open the panel.';

  @override
  String get adminNoCoursesTitle => 'No courses yet';

  @override
  String get adminNoCoursesMessage => 'The courses you add will appear here.';

  @override
  String get adminPublished => 'Published';

  @override
  String get adminDraft => 'Draft';

  @override
  String get adminSaveFailed => 'Couldn\'t save. Please try again.';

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
  String get errorEmailInUse =>
      'This email is already registered. Try logging in.';

  @override
  String get errorTooManyRequests =>
      'Too many attempts. Please try again in a moment.';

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
  String get validationPasswordMismatch => 'The passwords do not match';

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

  @override
  String get registerTitle => 'Start your journey with us';

  @override
  String get registerSubtitle => 'One account opens the doors to knowledge.';

  @override
  String get fieldFullName => 'Full name';

  @override
  String get hintFullName => 'Enter your full name';

  @override
  String get fieldPhone => 'Phone number';

  @override
  String get hintPhone => '01xxxxxxxxx';

  @override
  String get fieldGovernorate => 'Governorate';

  @override
  String get hintGovernorate => 'Choose your governorate';

  @override
  String get hintNewPassword => 'At least 8 characters';

  @override
  String get registerTerms =>
      'By creating an account, you agree to the Terms and Privacy Policy.';

  @override
  String get registerButton => 'Create account';

  @override
  String get registerHaveAccount => 'Already have an account?';

  @override
  String get goToLogin => 'Log in';

  @override
  String get forgotSubtitle =>
      'Enter your email and we will send you a link to reset your password.';

  @override
  String get sendResetLink => 'Send link';

  @override
  String get resetSentTitle => 'Link sent';

  @override
  String get resetSentMessage =>
      'If this email is registered with us, you will receive a message with the steps to reset your password.';

  @override
  String get backToLogin => 'Back to login';

  @override
  String greetingName(String name) {
    return 'Hello, $name';
  }

  @override
  String get searchHint => 'Search for a course or unit';

  @override
  String get categoryAll => 'All';

  @override
  String get categoryBac2 => '2nd Baccalaureate';

  @override
  String get categoryBac1 => '1st Baccalaureate';

  @override
  String get categoryPrep3 => '3rd Prep';

  @override
  String get categoryPrep2 => '2nd Prep';

  @override
  String get categoryPrep1 => '1st Prep';

  @override
  String get featuredCourses => 'Courses picked for you';

  @override
  String priceEgp(num price) {
    final intl.NumberFormat priceNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String priceString = priceNumberFormat.format(price);

    return '$priceString EGP';
  }

  @override
  String lessonsCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString lessons',
      one: '1 lesson',
      zero: 'No lessons',
    );
    return '$_temp0';
  }

  @override
  String get emptySearchTitle => 'No results found';

  @override
  String get emptySearchMessage => 'Try a different search or category.';

  @override
  String get emptyCoursesTitle => 'No courses yet';

  @override
  String get emptyCoursesMessage => 'New courses are coming soon.';

  @override
  String get loadErrorTitle => 'Couldn\'t load the data';

  @override
  String get courseDetailsTitle => 'Course details';

  @override
  String courseWithInstructor(String name) {
    return 'With $name';
  }

  @override
  String get courseContent => 'Course content';

  @override
  String get aboutInstructor => 'About the instructor';

  @override
  String buyButton(num price) {
    final intl.NumberFormat priceNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String priceString = priceNumberFormat.format(price);

    return 'Buy course for $priceString EGP';
  }

  @override
  String get continueLearning => 'Continue learning';

  @override
  String get purchasedBadge => 'Purchased';

  @override
  String get purchaseSuccess => 'Course purchased successfully';

  @override
  String get lessonLockedMessage => 'Buy the course to unlock this lesson';

  @override
  String durationMinutes(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString minutes',
      one: '1 minute',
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
      other: '$hoursString hours',
      one: '1 hour',
    );
    return '$_temp0';
  }

  @override
  String durationHoursAndMinutes(String hours, String minutes) {
    return '$hours $minutes';
  }

  @override
  String lessonNumberOfTotal(int number, int total) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Lesson $numberString of $totalString';
  }

  @override
  String get tabLessons => 'Lessons';

  @override
  String get tabAboutLesson => 'About the lesson';

  @override
  String get yourProgress => 'Your progress';

  @override
  String completedLessonsOfTotal(int completed, int total) {
    final intl.NumberFormat completedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Completed $completedString of $totalString lessons';
  }

  @override
  String percentValue(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    return '$valueString%';
  }

  @override
  String get videoLoadError => 'Couldn\'t play the video';

  @override
  String get videoLoadErrorMessage =>
      'Check your internet connection and try again.';

  @override
  String get lessonDuration => 'Lesson duration';

  @override
  String get instructorLabel => 'Instructor';

  @override
  String get goToCourse => 'View course';

  @override
  String get lessonLockedTitle => 'This lesson is locked';

  @override
  String get noLessonsYet => 'No lessons yet';

  @override
  String get myCoursesSubtitle =>
      'All your courses and your next steps in one place.';

  @override
  String get statCoursesPurchased => 'Courses purchased';

  @override
  String get statLessonsCompleted => 'Lessons completed';

  @override
  String completedOfTotal(int completed, int total) {
    final intl.NumberFormat completedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$completedString of $totalString';
  }

  @override
  String get yourCurrentCourses => 'Your courses';

  @override
  String get lifetimeAccess => 'Lifetime access after purchase';

  @override
  String lessonsWaiting(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString lessons waiting',
      one: '1 lesson waiting',
    );
    return '$_temp0';
  }

  @override
  String get notStartedYet => 'Not started yet';

  @override
  String get allLessonsCompleted => 'All lessons completed';

  @override
  String get startFirstLesson => 'Start the first lesson';

  @override
  String get reviewCourse => 'Review the course';

  @override
  String get myCoursesFooter =>
      'You can follow your courses anytime, anywhere.';

  @override
  String get noCoursesTitle => 'You haven\'t bought any course yet';

  @override
  String get noCoursesMessage =>
      'Buy a course to get started. Your progress will appear here.';

  @override
  String get browseCourses => 'Browse courses';

  @override
  String get editProfile => 'Edit';

  @override
  String memberSince(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMM(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Student account • Member since $dateString';
  }

  @override
  String get preferencesSection => 'App and learning preferences';

  @override
  String get lessonNotifications => 'Lesson notifications';

  @override
  String get wifiOnlyDownloads => 'Download over Wi-Fi only';

  @override
  String get defaultVideoQuality => 'Default video quality';

  @override
  String get qualityAuto => 'Auto';

  @override
  String get quality1080 => '1080p';

  @override
  String get quality720 => '720p';

  @override
  String get quality480 => '480p';

  @override
  String get quality360 => '360p';

  @override
  String get changePassword => 'Change password';

  @override
  String get helpSupport => 'Help & support';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get cancel => 'Cancel';

  @override
  String get logoutConfirmMessage => 'Do you want to log out of your account?';

  @override
  String get chooseLanguage => 'Choose language';

  @override
  String get chooseQuality => 'Choose quality';

  @override
  String get editProfileTitle => 'Edit profile';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get profileUpdated => 'Your details were updated';

  @override
  String get changePasswordSubtitle =>
      'Choose a strong password of at least 8 characters.';

  @override
  String get fieldCurrentPassword => 'Current password';

  @override
  String get fieldNewPassword => 'New password';

  @override
  String get fieldConfirmPassword => 'Confirm new password';

  @override
  String get passwordChanged => 'Password changed';

  @override
  String get errorWrongCurrentPassword => 'The current password is incorrect.';

  @override
  String get helpFaqTitle => 'Frequently asked questions';

  @override
  String get helpContactTitle => 'Contact us';

  @override
  String get helpContactHint => 'Tap any option to copy it.';

  @override
  String get copiedMessage => 'Copied';

  @override
  String get faq1Question => 'How do I buy a course?';

  @override
  String get faq1Answer =>
      'Open the course from the Courses tab, then tap \"Buy course\" on the details page.';

  @override
  String get faq2Question => 'Does the course stay available after I buy it?';

  @override
  String get faq2Answer =>
      'Yes. You pay once for each course and it stays available forever, with no renewal. Your progress stays saved.';

  @override
  String get faq3Question => 'The video does not play. What should I do?';

  @override
  String get faq3Answer =>
      'Check your internet connection, then tap \"Try again\" on the video screen.';

  @override
  String get faq4Question => 'How do I change the app language?';

  @override
  String get faq4Answer =>
      'In the Account tab, tap \"App language\" and choose Arabic or English.';

  @override
  String get privacyIntro =>
      'We care about your privacy. This page briefly explains how we handle your data.';

  @override
  String get privacyDataTitle => 'The data we collect';

  @override
  String get privacyDataBody =>
      'We collect your name, email, phone number and governorate to create your account, and your lesson progress to show it to you.';

  @override
  String get privacyUseTitle => 'How we use your data';

  @override
  String get privacyUseBody =>
      'We use your data to run your account, show your progress and improve the learning experience.';

  @override
  String get privacyChoicesTitle => 'Your choices';

  @override
  String get privacyChoicesBody =>
      'You can edit your details from the Account page, and contact us with any question about your data.';

  @override
  String get governorateCairo => 'Cairo';

  @override
  String get governorateGiza => 'Giza';

  @override
  String get governorateAlexandria => 'Alexandria';

  @override
  String get governorateQalyubia => 'Qalyubia';

  @override
  String get governoratePortSaid => 'Port Said';

  @override
  String get governorateSuez => 'Suez';

  @override
  String get governorateDakahlia => 'Dakahlia';

  @override
  String get governorateSharqia => 'Sharqia';

  @override
  String get governorateGharbia => 'Gharbia';

  @override
  String get governorateMonufia => 'Monufia';

  @override
  String get governorateBeheira => 'Beheira';

  @override
  String get governorateKafrElSheikh => 'Kafr El Sheikh';

  @override
  String get governorateDamietta => 'Damietta';

  @override
  String get governorateIsmailia => 'Ismailia';

  @override
  String get governorateFayoum => 'Fayoum';

  @override
  String get governorateBeniSuef => 'Beni Suef';

  @override
  String get governorateMinya => 'Minya';

  @override
  String get governorateAssiut => 'Assiut';

  @override
  String get governorateSohag => 'Sohag';

  @override
  String get governorateQena => 'Qena';

  @override
  String get governorateLuxor => 'Luxor';

  @override
  String get governorateAswan => 'Aswan';

  @override
  String get governorateRedSea => 'Red Sea';

  @override
  String get governorateNewValley => 'New Valley';

  @override
  String get governorateMatrouh => 'Matrouh';

  @override
  String get governorateNorthSinai => 'North Sinai';

  @override
  String get governorateSouthSinai => 'South Sinai';
}
