/// All route paths in one place. Never write a path as plain text elsewhere.
class AppRoutes {
  AppRoutes._();

  /// The empty address. It is sent to the splash, then to the right page.
  static const String root = '/';

  // Before login
  static const String splash = '/splash';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';

  // Main tabs
  static const String courses = '/courses';
  static const String myCourses = '/my-courses';
  static const String account = '/account';

  // Pages inside the account tab.
  // The "segment" is the last part, used when we build the router.
  static const String editProfileSegment = 'edit-profile';
  static const String changePasswordSegment = 'change-password';
  static const String helpSupportSegment = 'help';
  static const String privacyPolicySegment = 'privacy';

  static const String editProfile = '$account/$editProfileSegment';
  static const String changePassword = '$account/$changePasswordSegment';
  static const String helpSupport = '$account/$helpSupportSegment';
  static const String privacyPolicy = '$account/$privacyPolicySegment';

  static const String admin = '$account/$adminSegment';

  static const String adminSegment = 'admin';

  /// The name of the id inside the course details path.
  static const String courseIdParam = 'courseId';

  /// The name of the id inside the lesson path.
  static const String lessonIdParam = 'lessonId';

  /// The word in the address of the lesson screen.
  static const String learnSegment = 'learn';

  /// The address of one course, e.g. /courses/bac2-unit1
  static String courseDetails(String courseId) => '$courses/$courseId';

  /// The lesson screen of a course, opened from the "Courses" tab.
  /// Without [lessonId] it opens the next lesson the student should watch.
  ///   /courses/bac2-unit1/learn
  ///   /courses/bac2-unit1/learn/bac2-unit1-lesson-2
  static String learn(String courseId, {String? lessonId}) {
    final String base = '$courses/$courseId/$learnSegment';
    return lessonId == null ? base : '$base/$lessonId';
  }

  /// The same lesson screen, opened from the "My courses" tab,
  /// so the back button returns to "My courses".
  static String myCoursesLearn(String courseId, {String? lessonId}) {
    final String base = '$myCourses/$courseId/$learnSegment';
    return lessonId == null ? base : '$base/$lessonId';
  }

  /// Pages a logged-out user is allowed to see.
  static const List<String> authPages = [login, register, forgotPassword];
}
