import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/network/app_exception.dart';
import '../../data/models/admin_course_model.dart';
import '../../data/repositories/admin_repository.dart';
import 'admin_courses_state.dart';

/// The list of all courses in the teacher panel.
class AdminCoursesCubit extends Cubit<AdminCoursesState> {
  AdminCoursesCubit(this._repository) : super(const AdminCoursesState());

  final AdminRepository _repository;

  /// Used for the first load, the retry button and pull-to-refresh.
  Future<void> loadCourses() async {
    final bool hasData = state.items.isNotEmpty;

    // The skeleton shows only when there is nothing to show yet.
    if (!hasData) emit(state.copyWith(status: AdminCoursesStatus.loading));

    try {
      final List<AdminCourseModel> items = await _repository.getCourses();
      if (isClosed) return;
      emit(state.copyWith(status: AdminCoursesStatus.success, items: items));
    } on AppException catch (error) {
      if (isClosed || hasData) return; // A failed refresh keeps the old list.
      emit(state.copyWith(status: AdminCoursesStatus.failure, error: error));
    } catch (_) {
      if (isClosed || hasData) return;
      emit(
        state.copyWith(
          status: AdminCoursesStatus.failure,
          error: const AppException(ExceptionType.unknown),
        ),
      );
    }
  }

  /// Shows the change immediately, then saves it.
  /// If saving fails the switch goes back and we return false.
  Future<bool> setPublished(AdminCourseModel item, bool published) async {
    _replace(item.copyWith(published: published));

    try {
      await _repository.setPublished(item.course.id, published);
      return true;
    } catch (_) {
      _replace(item); // Put the old value back.
      return false;
    }
  }

  void _replace(AdminCourseModel updated) {
    if (isClosed) return;

    emit(
      state.copyWith(
        items: [
          for (final item in state.items)
            item.course.id == updated.course.id ? updated : item,
        ],
      ),
    );
  }
}
