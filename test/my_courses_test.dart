import 'dart:convert';

import 'package:code_zone/core/network/app_exception.dart';
import 'package:code_zone/core/storage/local_storage.dart';
import 'package:code_zone/features/courses/data/repositories/mock_course_repository.dart';
import 'package:code_zone/features/courses/data/repositories/mock_enrollments.dart';
import 'package:code_zone/features/my_courses/data/models/subscription_model.dart';
import 'package:code_zone/features/my_courses/data/repositories/mock_my_courses_repository.dart';
import 'package:code_zone/features/my_courses/presentation/cubit/my_courses_cubit.dart';
import 'package:code_zone/features/my_courses/presentation/cubit/my_courses_state.dart';
import 'package:code_zone/features/video_player/data/repositories/local_progress_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late LocalStorage storage;
  late MockCourseRepository courses;
  late LocalProgressRepository progress;
  late MockMyCoursesRepository repository;

  setUp(() async {
    MockCourseRepository.simulateError = false;
    SharedPreferences.setMockInitialValues({});
    storage = LocalStorage(await SharedPreferences.getInstance());

    courses = MockCourseRepository(storage, delay: Duration.zero);
    progress = LocalProgressRepository(storage);
    repository = MockMyCoursesRepository(
      courseRepository: courses,
      progressRepository: progress,
      enrollments: MockEnrollments(storage),
    );
  });

  group('MockEnrollments', () {
    test('a bought course is purchased', () async {
      final enrollments = MockEnrollments(storage);
      expect(enrollments.isPurchased('bac2-unit1'), isFalse);

      await enrollments.subscribe('bac2-unit1');

      expect(enrollments.isPurchased('bac2-unit1'), isTrue);
    });

    test('buying twice keeps the first purchase date', () async {
      final enrollments = MockEnrollments(storage);
      await enrollments.subscribe('bac2-unit1');
      final first = enrollments.readAll()['bac2-unit1'];

      await enrollments.subscribe('bac2-unit1');

      expect(enrollments.readAll()['bac2-unit1'], first);
    });
  });

  group('SubscriptionModel', () {
    test('progress numbers are calculated from the lessons', () async {
      await courses.subscribe('bac2-unit1');
      await progress.markCompleted('bac2-unit1-lesson-1');

      final list = await repository.getSubscriptions();
      final subscription = list.single;

      expect(subscription.completedLessons, 1);
      expect(subscription.totalLessons, 4);
      expect(subscription.progress, 0.25);
      expect(subscription.percent, 25);
      expect(subscription.isStarted, isTrue);
      expect(subscription.isFinished, isFalse);
    });

    test('fromJson reads all the fields', () {
      final subscription = SubscriptionModel.fromJson({
        'course': {
          'id': 'c1',
          'title': 'Title',
          'description': 'Description',
          'category': 'bac2',
          'instructor_name': 'Eng. Ali',
          'instructor_title': 'Teacher',
          'price': 250,
          'lessons_count': 4,
          'duration_minutes': 80,
          'preview_text': 'x',
        },
        'purchased_at': '2026-07-01T00:00:00.000',
        'completed_lessons': 2,
        'total_lessons': 4,
      });

      expect(subscription.course.id, 'c1');
      expect(subscription.progress, 0.5);
      expect(subscription.purchasedAt, DateTime(2026, 7, 1));
    });
  });

  group('MockMyCoursesRepository', () {
    test('returns nothing when there are no subscriptions', () async {
      expect(await repository.getSubscriptions(), isEmpty);
    });

    test('a course bought long ago is still open (no expiry)', () async {
      await storage.saveEnrollmentsJson(
        jsonEncode({'bac2-unit1': '2020-01-01T00:00:00.000'}),
      );

      final details = await courses.getCourseDetails('bac2-unit1');

      expect(details.isEnrolled, isTrue);
    });

    test('a failure in the courses is passed on as an AppException', () async {
      await courses.subscribe('bac2-unit1');
      MockCourseRepository.simulateError = true;

      expect(repository.getSubscriptions(), throwsA(isA<AppException>()));
    });
  });

  group('MyCoursesCubit', () {
    test('the numbers of the green card match the design example', () async {
      await courses.subscribe('bac2-unit1'); // 4 lessons
      await courses.subscribe('bac2-unit2'); // 3 lessons
      await progress.markCompleted('bac2-unit1-lesson-1');

      final cubit = MyCoursesCubit(repository);
      await cubit.loadSubscriptions();

      expect(cubit.state.status, MyCoursesStatus.success);
      expect(cubit.state.coursesCount, 2);
      expect(cubit.state.completedLessons, 1);
      expect(cubit.state.totalLessons, 7);

      await cubit.close();
    });

    test('the newest purchase comes first and all are counted', () async {
      await storage.saveEnrollmentsJson(
        jsonEncode({
          'prep1-unit1': '2020-01-01T00:00:00.000', // bought long ago
          'bac2-unit1': DateTime.now().toIso8601String(),
        }),
      );

      final cubit = MyCoursesCubit(repository);
      await cubit.loadSubscriptions();

      expect(cubit.state.subscriptions.first.course.id, 'bac2-unit1');
      expect(cubit.state.subscriptions.last.course.id, 'prep1-unit1');
      expect(cubit.state.coursesCount, 2);

      await cubit.close();
    });

    test('emits failure when the first load fails', () async {
      await courses.subscribe('bac2-unit1');
      MockCourseRepository.simulateError = true;

      final cubit = MyCoursesCubit(repository);
      await cubit.loadSubscriptions();

      expect(cubit.state.status, MyCoursesStatus.failure);
      expect(cubit.state.error?.type, ExceptionType.noInternet);

      await cubit.close();
    });

    test('a failed reload keeps the old data', () async {
      await courses.subscribe('bac2-unit1');

      final cubit = MyCoursesCubit(repository);
      await cubit.loadSubscriptions();

      MockCourseRepository.simulateError = true;
      await cubit.loadSubscriptions();

      expect(cubit.state.status, MyCoursesStatus.success);
      expect(cubit.state.subscriptions.length, 1);

      await cubit.close();
    });
  });
}
