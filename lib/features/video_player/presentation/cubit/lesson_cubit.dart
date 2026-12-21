import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/network/app_exception.dart';
import '../../../courses/data/models/course_details_model.dart';
import '../../../courses/data/models/lesson_model.dart';
import '../../../courses/data/repositories/course_repository.dart';
import '../../data/repositories/progress_repository.dart';
import 'lesson_state.dart';

/// Loads a course with its lessons and the student's progress,
/// and keeps track of the lesson being watched.
class LessonCubit extends Cubit<LessonState> {
  LessonCubit({
    required CourseRepository courseRepository,
    required ProgressRepository progressRepository,
    required String courseId,
    String? lessonId,
  }) : _courseRepository = courseRepository,
       _progressRepository = progressRepository,
       _courseId = courseId,
       _initialLessonId = lessonId,
       super(const LessonState());

  final CourseRepository _courseRepository;
  final ProgressRepository _progressRepository;
  final String _courseId;

  /// The lesson from the address. Null means "continue where I stopped".
  final String? _initialLessonId;

  Future<void> load() async {
    emit(const LessonState()); // Back to the loading state.

    try {
      final CourseDetailsModel details = await _courseRepository
          .getCourseDetails(_courseId);
      final Set<String> completed = await _progressRepository
          .getCompletedLessonIds();

      final LessonModel? lesson = _pickLesson(details, completed);
      final Duration start = lesson == null
          ? Duration.zero
          : await _progressRepository.getLastPosition(lesson.id);

      if (isClosed) return;
      emit(
        LessonState(
          status: LessonStatus.success,
          details: details,
          currentLessonId: lesson?.id,
          completedLessonIds: completed,
          startPosition: start,
        ),
      );
    } on AppException catch (error) {
      if (isClosed) return;
      emit(LessonState(status: LessonStatus.failure, error: error));
    } catch (_) {
      if (isClosed) return;
      emit(
        const LessonState(
          status: LessonStatus.failure,
          error: AppException(ExceptionType.unknown),
        ),
      );
    }
  }

  /// Which lesson to show first.
  LessonModel? _pickLesson(CourseDetailsModel details, Set<String> completed) {
    final List<LessonModel> lessons = details.lessons;
    if (lessons.isEmpty) return null;

    // 1) The lesson in the address (even if it is locked: the screen
    //    explains that).
    final String? wanted = _initialLessonId;
    if (wanted != null) {
      for (final LessonModel lesson in lessons) {
        if (lesson.id == wanted) return lesson;
      }
    }

    // 2) Continue: the first open lesson that is not finished yet.
    for (final LessonModel lesson in lessons) {
      if (details.isLessonUnlocked(lesson) && !completed.contains(lesson.id)) {
        return lesson;
      }
    }

    // 3) Everything is finished: start again from the first lesson.
    return lessons.first;
  }

  /// Switches to another lesson (locked lessons are ignored).
  Future<void> selectLesson(String lessonId) async {
    final CourseDetailsModel? details = state.details;
    if (details == null || lessonId == state.currentLessonId) return;

    LessonModel? lesson;
    for (final LessonModel item in details.lessons) {
      if (item.id == lessonId) lesson = item;
    }
    if (lesson == null || !details.isLessonUnlocked(lesson)) return;

    final Duration start = await _progressRepository.getLastPosition(lessonId);
    if (isClosed) return;

    emit(state.copyWith(currentLessonId: lessonId, startPosition: start));
  }

  /// Called by the player every few seconds. It does not change the screen.
  Future<void> savePosition(String lessonId, Duration position) {
    return _progressRepository.savePosition(lessonId, position);
  }

  /// Called by the player when the student watched most of the lesson.
  Future<void> markCompleted(String lessonId) async {
    if (state.completedLessonIds.contains(lessonId)) return;
    try {
      await _progressRepository.markCompleted(lessonId);
    } on AppException {
      // Saving failed (for example no internet). The student keeps watching,
      // and the lesson can be marked again later.
      return;
    }
    if (isClosed) return;

    emit(
      state.copyWith(
        completedLessonIds: {...state.completedLessonIds, lessonId},
      ),
    );
  }
}
