import '../models/course_model.dart';

/// Everything the app can ask about courses.
/// Throws [AppException] when something goes wrong.
abstract class CourseRepository {
  Future<List<CourseModel>> getCourses();
}
