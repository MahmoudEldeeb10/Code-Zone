import '../../../courses/data/models/course_details_model.dart';
import '../../../courses/data/repositories/course_repository.dart';
import '../../../courses/data/repositories/mock_enrollments.dart';
import '../../../video_player/data/repositories/progress_repository.dart';
import '../models/subscription_model.dart';
import 'my_courses_repository.dart';

/// Builds the subscriptions from the fake data we already have:
/// the saved subscriptions, the courses with their lessons, and the
/// lesson progress.
class MockMyCoursesRepository implements MyCoursesRepository {
  MockMyCoursesRepository({
    required CourseRepository courseRepository,
    required ProgressRepository progressRepository,
    required MockEnrollments enrollments,
  }) : _courses = courseRepository,
       _progress = progressRepository,
       _enrollments = enrollments;

  final CourseRepository _courses;
  final ProgressRepository _progress;
  final MockEnrollments _enrollments;

  @override
  Future<List<SubscriptionModel>> getSubscriptions() async {
    final Map<String, DateTime> enrollments = _enrollments.readAll();
    if (enrollments.isEmpty) return [];

    final Set<String> completed = await _progress.getCompletedLessonIds();

    // Loads all the courses at the same time (not one after the other).
    final List<CourseDetailsModel> detailsList = await Future.wait([
      for (final String courseId in enrollments.keys)
        _courses.getCourseDetails(courseId),
    ]);

    return [
      for (final CourseDetailsModel details in detailsList)
        SubscriptionModel(
          course: details.course,
          startedAt: enrollments[details.course.id]!,
          expiresAt: MockEnrollments.expiryOf(enrollments[details.course.id]!),
          totalLessons: details.lessons.length,
          completedLessons: details.lessons
              .where((l) => completed.contains(l.id))
              .length,
        ),
    ];
  }
}
