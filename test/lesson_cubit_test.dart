import 'package:code_zone/core/network/app_exception.dart';
import 'package:code_zone/core/storage/local_storage.dart';
import 'package:code_zone/features/courses/data/repositories/mock_course_repository.dart';
import 'package:code_zone/features/video_player/data/repositories/local_progress_repository.dart';
import 'package:code_zone/features/video_player/presentation/cubit/lesson_cubit.dart';
import 'package:code_zone/features/video_player/presentation/cubit/lesson_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late MockCourseRepository courses;
  late LocalProgressRepository progress;

  setUp(() async {
    MockCourseRepository.simulateError = false;
    SharedPreferences.setMockInitialValues({});
    final storage = LocalStorage(await SharedPreferences.getInstance());

    courses = MockCourseRepository(storage, delay: Duration.zero);
    progress = LocalProgressRepository(storage);
  });

  LessonCubit createCubit({String courseId = 'bac2-unit1', String? lessonId}) {
    return LessonCubit(
      courseRepository: courses,
      progressRepository: progress,
      courseId: courseId,
      lessonId: lessonId,
    );
  }

  test('opens the first lesson when nothing was watched', () async {
    final cubit = createCubit();
    await cubit.load();

    expect(cubit.state.status, LessonStatus.success);
    expect(cubit.state.currentLessonId, 'bac2-unit1-lesson-1');
    expect(cubit.state.currentNumber, 1);
    expect(cubit.state.isCurrentLocked, isFalse);
    expect(cubit.state.completedCount, 0);

    await cubit.close();
  });

  test('continues from the first lesson that is not finished', () async {
    await courses.subscribe('bac2-unit1');
    await progress.markCompleted('bac2-unit1-lesson-1');

    final cubit = createCubit();
    await cubit.load();

    expect(cubit.state.currentLessonId, 'bac2-unit1-lesson-2');
    expect(cubit.state.completedCount, 1);
    expect(cubit.state.progress, 0.25);

    await cubit.close();
  });

  test('a locked lesson in the address is flagged as locked', () async {
    final cubit = createCubit(lessonId: 'bac2-unit1-lesson-3');
    await cubit.load();

    expect(cubit.state.currentLessonId, 'bac2-unit1-lesson-3');
    expect(cubit.state.isCurrentLocked, isTrue);

    await cubit.close();
  });

  test('selectLesson ignores a locked lesson', () async {
    final cubit = createCubit();
    await cubit.load();

    await cubit.selectLesson('bac2-unit1-lesson-2');

    expect(cubit.state.currentLessonId, 'bac2-unit1-lesson-1');

    await cubit.close();
  });

  test('selectLesson switches and loads the saved position', () async {
    await courses.subscribe('bac2-unit1');
    await progress.savePosition(
      'bac2-unit1-lesson-3',
      const Duration(seconds: 42),
    );

    final cubit = createCubit();
    await cubit.load();
    await cubit.selectLesson('bac2-unit1-lesson-3');

    expect(cubit.state.currentLessonId, 'bac2-unit1-lesson-3');
    expect(cubit.state.startPosition, const Duration(seconds: 42));

    await cubit.close();
  });

  test('markCompleted updates the progress and saves it', () async {
    final cubit = createCubit();
    await cubit.load();

    await cubit.markCompleted('bac2-unit1-lesson-1');
    await cubit.markCompleted('bac2-unit1-lesson-1'); // Twice: counts once.

    expect(cubit.state.completedCount, 1);
    expect(cubit.state.progress, 0.25);
    expect(await progress.getCompletedLessonIds(), {'bac2-unit1-lesson-1'});

    await cubit.close();
  });

  test('emits failure when the course does not exist', () async {
    final cubit = createCubit(courseId: 'does-not-exist');
    await cubit.load();

    expect(cubit.state.status, LessonStatus.failure);
    expect(cubit.state.error?.type, ExceptionType.server);

    await cubit.close();
  });
}
