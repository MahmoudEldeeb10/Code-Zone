import '../models/course_details_model.dart';
import '../models/course_model.dart';

/// Everything the app can ask about courses.
/// Throws [AppException] when something goes wrong.
abstract class CourseRepository {
  Future<List<CourseModel>> getCourses();

  /// The course, its lessons and whether the student is subscribed.
  Future<CourseDetailsModel> getCourseDetails(String courseId);

  /// Subscribes the student to the course.
  Future<void> subscribe(String courseId);
}
