import '../models/admin_course_model.dart';

/// Everything the teacher panel can do.
/// All methods throw AppException when something goes wrong.
abstract class AdminRepository {
  /// True when the logged-in account is a teacher account.
  Future<bool> isAdmin();

  /// ALL the courses, including the ones that are not published.
  Future<List<AdminCourseModel>> getCourses();

  Future<void> setPublished(String courseId, bool published);
}
