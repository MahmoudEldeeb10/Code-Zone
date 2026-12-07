/// The student's progress: where he stopped in each lesson and which
/// lessons he finished.
abstract class ProgressRepository {
  /// Where the student stopped in this lesson (zero if never watched).
  Future<Duration> getLastPosition(String lessonId);

  Future<void> savePosition(String lessonId, Duration position);

  /// The ids of all the lessons the student finished.
  Future<Set<String>> getCompletedLessonIds();

  Future<void> markCompleted(String lessonId);
}
