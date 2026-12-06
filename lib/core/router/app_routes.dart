/// All route paths in one place. Never write a path as plain text elsewhere.
class AppRoutes {
  AppRoutes._();

  // Before login
  static const String splash = '/splash';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';

  // Main tabs
  static const String courses = '/courses';
  static const String myCourses = '/my-courses';
  static const String account = '/account';

  /// Pages a logged-out user is allowed to see.
  static const List<String> authPages = [login, register, forgotPassword];
}
