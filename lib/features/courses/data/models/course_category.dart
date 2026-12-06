/// Category keys. The backend should send one of these in `category`.
class CourseCategory {
  CourseCategory._();

  static const String all = 'all';
  static const String math = 'math';
  static const String science = 'science';
  static const String languages = 'languages';

  /// The filter buttons, in the order they appear.
  static const List<String> filters = [all, math, science, languages];
}
