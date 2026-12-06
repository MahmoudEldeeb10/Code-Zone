import 'package:code_zone/core/network/app_exception.dart';
import 'package:code_zone/core/storage/local_storage.dart';
import 'package:code_zone/features/courses/data/models/course_category.dart';
import 'package:code_zone/features/courses/data/models/course_details_model.dart';
import 'package:code_zone/features/courses/data/models/course_model.dart';
import 'package:code_zone/features/courses/data/repositories/course_repository.dart';
import 'package:code_zone/features/courses/data/repositories/mock_course_repository.dart';
import 'package:code_zone/features/courses/presentation/cubit/courses_cubit.dart';
import 'package:code_zone/features/courses/presentation/cubit/courses_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A repository that returns exactly the list we give it.
class _FakeCourseRepository implements CourseRepository {
  _FakeCourseRepository(this.courses);

  final List<CourseModel> courses;

  @override
  Future<List<CourseModel>> getCourses() async => courses;

  @override
  Future<CourseDetailsModel> getCourseDetails(String courseId) {
    throw UnimplementedError();
  }

  @override
  Future<void> subscribe(String courseId) {
    throw UnimplementedError();
  }
}

void main() {
  late MockCourseRepository repository;
  late CoursesCubit cubit;

  setUp(() async {
    MockCourseRepository.simulateError = false;
    SharedPreferences.setMockInitialValues({});
    final storage = LocalStorage(await SharedPreferences.getInstance());

    repository = MockCourseRepository(storage, delay: Duration.zero);
    cubit = CoursesCubit(repository);
  });

  tearDown(() => cubit.close());

  test('starts in the loading state', () {
    expect(cubit.state.status, CoursesStatus.loading);
  });

  test('loads the courses', () async {
    await cubit.loadCourses();

    expect(cubit.state.status, CoursesStatus.success);
    expect(cubit.state.courses, isNotEmpty);
  });

  test(
    'shows 2nd Baccalaureate first, then 1st, then the prep years',
    () async {
      final original = await repository.getCourses();

      // The backend sends the courses in the wrong order.
      final other = CoursesCubit(
        _FakeCourseRepository(original.reversed.toList()),
      );
      await other.loadCourses();

      expect(other.state.courses.map((c) => c.category), [
        CourseCategory.bac2,
        CourseCategory.bac2,
        CourseCategory.bac1,
        CourseCategory.bac1,
        CourseCategory.prep3,
        CourseCategory.prep2,
        CourseCategory.prep1,
      ]);

      await other.close();
    },
  );

  test('filters by category', () async {
    await cubit.loadCourses();
    cubit.selectCategory(CourseCategory.bac2);

    final visible = cubit.state.visibleCourses;
    expect(visible.length, 2);
    expect(visible.every((c) => c.category == CourseCategory.bac2), isTrue);
  });

  test('searches by title and by instructor', () async {
    await cubit.loadCourses();

    cubit.search('الوحدة الثانية');
    expect(cubit.state.visibleCourses.map((c) => c.id), [
      'bac2-unit2',
      'bac1-unit2',
    ]);

    cubit.search('منى');
    expect(cubit.state.visibleCourses.single.id, 'prep2-unit1');
  });

  test('search and category work together', () async {
    await cubit.loadCourses();
    cubit.selectCategory(CourseCategory.bac1);
    cubit.search('الوحدة الثانية');

    expect(cubit.state.visibleCourses.single.id, 'bac1-unit2');
  });

  test('no match gives an empty list but still success', () async {
    await cubit.loadCourses();
    cubit.search('zzzzzz');

    expect(cubit.state.status, CoursesStatus.success);
    expect(cubit.state.visibleCourses, isEmpty);
  });

  test('emits failure when the first load fails', () async {
    MockCourseRepository.simulateError = true;

    await cubit.loadCourses();

    expect(cubit.state.status, CoursesStatus.failure);
    expect(cubit.state.error?.type, ExceptionType.noInternet);
  });

  test('a failed refresh keeps the old list', () async {
    await cubit.loadCourses();
    MockCourseRepository.simulateError = true;

    await cubit.loadCourses();

    expect(cubit.state.status, CoursesStatus.success);
    expect(cubit.state.courses, isNotEmpty);
  });
}
