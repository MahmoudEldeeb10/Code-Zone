import 'package:code_zone/core/network/app_exception.dart';
import 'package:code_zone/features/admin/data/models/admin_course_model.dart';
import 'package:code_zone/features/admin/data/repositories/admin_repository.dart';
import 'package:code_zone/features/admin/presentation/cubit/admin_access_cubit.dart';
import 'package:code_zone/features/admin/presentation/cubit/admin_courses_cubit.dart';
import 'package:code_zone/features/admin/presentation/cubit/admin_courses_state.dart';
import 'package:code_zone/features/auth/data/models/user_model.dart';
import 'package:code_zone/features/auth/data/repositories/auth_repository.dart';
import 'package:code_zone/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:code_zone/features/courses/data/models/course_category.dart';
import 'package:code_zone/features/courses/data/models/course_model.dart';
import 'package:flutter_test/flutter_test.dart';

/// An auth repository that does nothing (we only need the AuthCubit).
class _FakeAuthRepository implements AuthRepository {
  @override
  Future<UserModel?> getCurrentUser() async => null;

  @override
  Future<UserModel> login({required String email, required String password}) {
    throw UnimplementedError();
  }

  @override
  Future<UserModel> register({
    required String fullName,
    required String email,
    required String phone,
    required String governorate,
    required String password,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<void> forgotPassword({required String email}) async {}

  @override
  Future<void> logout() async {}
}

class _FakeAdminRepository implements AdminRepository {
  _FakeAdminRepository({
    this.isAdminAccount = true,
    this.checkFails = false,
    this.saveFails = false,
    this.courses = const [],
  });

  final bool isAdminAccount;
  final bool checkFails;
  final bool saveFails;
  final List<AdminCourseModel> courses;

  @override
  Future<bool> isAdmin() async {
    if (checkFails) throw const AppException(ExceptionType.server);
    return isAdminAccount;
  }

  @override
  Future<List<AdminCourseModel>> getCourses() async => courses;

  @override
  Future<void> setPublished(String courseId, bool published) async {
    if (saveFails) throw const AppException(ExceptionType.noInternet);
  }
}

final UserModel _user = UserModel(
  id: 'u1',
  fullName: 'Test User',
  email: 'test@test.com',
  phone: '01000000000',
  governorate: 'cairo',
  joinedAt: DateTime(2026),
);

AdminCourseModel _item(String id, {bool published = false}) {
  return AdminCourseModel(
    course: CourseModel(
      id: id,
      title: 'Course $id',
      description: 'Description',
      category: CourseCategory.bac2,
      instructorName: 'Teacher',
      instructorTitle: 'Title',
      price: 100,
      lessonsCount: 2,
      durationMinutes: 30,
      previewText: 'x',
    ),
    published: published,
    order: 0,
  );
}

void main() {
  group('AdminAccessCubit', () {
    late AuthCubit authCubit;

    setUp(() => authCubit = AuthCubit(_FakeAuthRepository()));
    tearDown(() => authCubit.close());

    test('is unknown while nobody is logged in yet', () async {
      final cubit = AdminAccessCubit(
        repository: _FakeAdminRepository(),
        authCubit: authCubit,
      );

      expect(cubit.state, AdminAccess.unknown);
      await cubit.close();
    });

    test('a teacher account gets access after login', () async {
      final cubit = AdminAccessCubit(
        repository: _FakeAdminRepository(isAdminAccount: true),
        authCubit: authCubit,
      );

      authCubit.onAuthenticated(_user);
      await pumpEventQueue();

      expect(cubit.state, AdminAccess.admin);
      await cubit.close();
    });

    test('a student does not get access', () async {
      final cubit = AdminAccessCubit(
        repository: _FakeAdminRepository(isAdminAccount: false),
        authCubit: authCubit,
      );

      authCubit.onAuthenticated(_user);
      await pumpEventQueue();

      expect(cubit.state, AdminAccess.notAdmin);
      await cubit.close();
    });

    test('a failed check means no access', () async {
      final cubit = AdminAccessCubit(
        repository: _FakeAdminRepository(checkFails: true),
        authCubit: authCubit,
      );

      authCubit.onAuthenticated(_user);
      await pumpEventQueue();

      expect(cubit.state, AdminAccess.notAdmin);
      await cubit.close();
    });

    test('logout removes the access', () async {
      final cubit = AdminAccessCubit(
        repository: _FakeAdminRepository(),
        authCubit: authCubit,
      );

      authCubit.onAuthenticated(_user);
      await pumpEventQueue();
      expect(cubit.state, AdminAccess.admin);

      await authCubit.logout();
      await pumpEventQueue();

      expect(cubit.state, AdminAccess.notAdmin);
      await cubit.close();
    });
  });

  group('AdminCoursesCubit', () {
    test('loads the courses', () async {
      final cubit = AdminCoursesCubit(
        _FakeAdminRepository(courses: [_item('a'), _item('b')]),
      );

      await cubit.loadCourses();

      expect(cubit.state.status, AdminCoursesStatus.success);
      expect(cubit.state.items.length, 2);
      await cubit.close();
    });

    test('publishing a course is saved and shown', () async {
      final item = _item('a');
      final cubit = AdminCoursesCubit(_FakeAdminRepository(courses: [item]));
      await cubit.loadCourses();

      final bool saved = await cubit.setPublished(item, true);

      expect(saved, isTrue);
      expect(cubit.state.items.first.published, isTrue);
      await cubit.close();
    });

    test('when saving fails the switch goes back', () async {
      final item = _item('a');
      final cubit = AdminCoursesCubit(
        _FakeAdminRepository(courses: [item], saveFails: true),
      );
      await cubit.loadCourses();

      final bool saved = await cubit.setPublished(item, true);

      expect(saved, isFalse);
      expect(cubit.state.items.first.published, isFalse);
      await cubit.close();
    });
  });
}
