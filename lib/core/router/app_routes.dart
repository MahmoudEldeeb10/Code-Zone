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

  /// The name of the id inside the course details path.
  static const String courseIdParam = 'courseId';

  /// The address of one course, e.g. /courses/bac2-unit1
  static String courseDetails(String courseId) => '$courses/$courseId';

  /// Pages a logged-out user is allowed to see.
  static const List<String> authPages = [login, register, forgotPassword];
}