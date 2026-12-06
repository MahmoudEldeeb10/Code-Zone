import 'package:code_zone/core/network/app_exception.dart';
import 'package:code_zone/features/courses/data/models/course_category.dart';
import 'package:code_zone/features/courses/data/repositories/mock_course_repository.dart';
import 'package:code_zone/features/courses/presentation/cubit/courses_cubit.dart';
import 'package:code_zone/features/courses/presentation/cubit/courses_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late CoursesCubit cubit;

  setUp(() {
    MockCourseRepository.simulateError = false;
    cubit = CoursesCubit(MockCourseRepository(delay: Duration.zero));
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

  test('filters by category', () async {
    await cubit.loadCourses();
    cubit.selectCategory(CourseCategory.science);

    final visible = cubit.state.visibleCourses;
    expect(visible.length, 2);
    expect(visible.every((c) => c.category == CourseCategory.science), isTrue);
  });

  test('searches by title and by instructor', () async {
    await cubit.loadCourses();

    cubit.search('الفيزياء');
    expect(cubit.state.visibleCourses.single.id, 'physics-basics');

    cubit.search('منى');
    expect(cubit.state.visibleCourses.single.id, 'english-grammar');
  });

  test('search and category work together', () async {
    await cubit.loadCourses();
    cubit.selectCategory(CourseCategory.science);
    cubit.search('الفيزياء');

    expect(cubit.state.visibleCourses.single.id, 'physics-basics');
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
