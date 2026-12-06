import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/network/app_exception.dart';
import '../../data/models/course_category.dart';
import '../../data/models/course_model.dart';
import '../../data/repositories/course_repository.dart';
import 'courses_state.dart';

/// Loads the courses and handles search and category filtering.
class CoursesCubit extends Cubit<CoursesState> {
  CoursesCubit(this._repository) : super(const CoursesState());

  final CourseRepository _repository;

  /// Used for the first load, the retry button and pull-to-refresh.
  Future<void> loadCourses() async {
    final bool hasData = state.courses.isNotEmpty;

    // Show the loading skeleton only when there is nothing to show yet.
    // On a refresh the old list stays visible.
    if (!hasData) emit(state.copyWith(status: CoursesStatus.loading));

    try {
      final List<CourseModel> courses = await _repository.getCourses();
      if (isClosed) return; // The screen was closed while we were waiting.
      emit(
        state.copyWith(
          status: CoursesStatus.success,
          courses: _sortByGrade(courses),
        ),
      );
    } on AppException catch (error) {
      if (isClosed || hasData) return; // A failed refresh keeps the old list.
      emit(state.copyWith(status: CoursesStatus.failure, error: error));
    } catch (_) {
      if (isClosed || hasData) return;
      emit(
        state.copyWith(
          status: CoursesStatus.failure,
          error: const AppException(ExceptionType.unknown),
        ),
      );
    }
  }

  void search(String query) => emit(state.copyWith(query: query));

  void selectCategory(String categoryKey) {
    emit(state.copyWith(categoryKey: categoryKey));
  }

  /// Orders the courses by grade: 2nd Baccalaureate first, then 1st
  /// Baccalaureate, then the preparatory years. Courses of the same grade
  /// keep the order the backend sent them in.
  List<CourseModel> _sortByGrade(List<CourseModel> courses) {
    int rank(CourseModel course) {
      final int index = CourseCategory.filters.indexOf(course.category);
      // A grade we do not know goes to the end.
      return index == -1 ? CourseCategory.filters.length : index;
    }

    final entries = courses.asMap().entries.toList();
    entries.sort((a, b) {
      final int byGrade = rank(a.value).compareTo(rank(b.value));
      return byGrade != 0 ? byGrade : a.key.compareTo(b.key);
    });

    return [for (final entry in entries) entry.value];
  }
}
