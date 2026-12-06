import 'package:code_zone/core/network/app_exception.dart';
import 'package:code_zone/core/storage/local_storage.dart';
import 'package:code_zone/features/courses/data/repositories/mock_course_repository.dart';
import 'package:code_zone/features/courses/presentation/cubit/course_details_cubit.dart';
import 'package:code_zone/features/courses/presentation/cubit/course_details_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late LocalStorage storage;
  late MockCourseRepository repository;

  setUp(() async {
    MockCourseRepository.simulateError = false;
    SharedPreferences.setMockInitialValues({});
    storage = LocalStorage(await SharedPreferences.getInstance());
    repository = MockCourseRepository(storage, delay: Duration.zero);
  });

  group('MockCourseRepository', () {
    test('every course has as many lessons as it says', () async {
      final courses = await repository.getCourses();

      for (final course in courses) {
        final details = await repository.getCourseDetails(course.id);
        expect(details.lessons.length, course.lessonsCount, reason: course.id);
      }
    });

    test('an unknown course throws an error', () {
      expect(
        repository.getCourseDetails('does-not-exist'),
        throwsA(isA<AppException>()),
      );
    });

    test('subscribing is saved on the device', () async {
      await repository.subscribe('bac2-unit1');

      // A new repository with the same storage still sees the subscription.
      final other = MockCourseRepository(storage, delay: Duration.zero);
      final details = await other.getCourseDetails('bac2-unit1');
      final notSubscribed = await other.getCourseDetails('bac2-unit2');

      expect(details.isEnrolled, isTrue);
      expect(notSubscribed.isEnrolled, isFalse);
    });
  });

  group('CourseDetailsCubit', () {
    late CourseDetailsCubit cubit;

    setUp(() => cubit = CourseDetailsCubit(repository, 'bac2-unit1'));
    tearDown(() => cubit.close());

    test('loads the details: only the first lesson is open', () async {
      await cubit.loadDetails();

      final details = cubit.state.details!;
      expect(cubit.state.status, CourseDetailsStatus.success);
      expect(details.isEnrolled, isFalse);
      expect(details.isLessonUnlocked(details.lessons[0]), isTrue);
      expect(details.isLessonUnlocked(details.lessons[1]), isFalse);
    });

    test('subscribing unlocks all the lessons', () async {
      await cubit.loadDetails();
      await cubit.subscribe();

      final details = cubit.state.details!;
      expect(details.isEnrolled, isTrue);
      expect(details.lessons.every(details.isLessonUnlocked), isTrue);
      expect(cubit.state.isSubscribing, isFalse);
    });

    test('a failed subscribe keeps the course locked', () async {
      await cubit.loadDetails();
      MockCourseRepository.simulateError = true;

      await cubit.subscribe();

      expect(cubit.state.subscribeError?.type, ExceptionType.noInternet);
      expect(cubit.state.details!.isEnrolled, isFalse);
      expect(cubit.state.isSubscribing, isFalse);
    });

    test('emits failure when the course does not exist', () async {
      final missing = CourseDetailsCubit(repository, 'does-not-exist');
      await missing.loadDetails();

      expect(missing.state.status, CourseDetailsStatus.failure);
      await missing.close();
    });
  });
}
