/// The course category is the school grade of the students.
/// The backend should send one of these keys in `category`.
class CourseCategory {
  CourseCategory._();

  static const String all = 'all';
  static const String bac2 = 'bac2'; // 2nd Baccalaureate
  static const String bac1 = 'bac1'; // 1st Baccalaureate
  static const String prep3 = 'prep3'; // 3rd Preparatory
  static const String prep2 = 'prep2'; // 2nd Preparatory
  static const String prep1 = 'prep1'; // 1st Preparatory

  /// The order of the filter buttons.
  /// The courses list uses the same order (2nd Baccalaureate first).
  static const List<String> filters = [all, bac2, bac1, prep3, prep2, prep1];
}
