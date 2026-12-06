import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/network/app_exception.dart';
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
      emit(state.copyWith(status: CoursesStatus.success, courses: courses));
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
}
