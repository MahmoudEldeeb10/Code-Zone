import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/network/app_exception.dart';
import '../../data/models/course_details_model.dart';
import '../../data/repositories/course_repository.dart';
import 'course_details_state.dart';

/// Loads one course with its lessons and handles the subscribe button.
class CourseDetailsCubit extends Cubit<CourseDetailsState> {
  CourseDetailsCubit(this._repository, this._courseId)
    : super(const CourseDetailsState());

  final CourseRepository _repository;
  final String _courseId;

  Future<void> loadDetails() async {
    emit(const CourseDetailsState()); // Back to the loading state.

    try {
      final CourseDetailsModel details = await _repository.getCourseDetails(
        _courseId,
      );
      if (isClosed) return;
      emit(
        CourseDetailsState(
          status: CourseDetailsStatus.success,
          details: details,
        ),
      );
    } on AppException catch (error) {
      if (isClosed) return;
      emit(
        CourseDetailsState(status: CourseDetailsStatus.failure, error: error),
      );
    } catch (_) {
      if (isClosed) return;
      emit(
        const CourseDetailsState(
          status: CourseDetailsStatus.failure,
          error: AppException(ExceptionType.unknown),
        ),
      );
    }
  }

  Future<void> subscribe() async {
    final CourseDetailsModel? details = state.details;

    // Ignore if there is nothing loaded, a request is running, or the
    // student is already subscribed.
    if (details == null || state.isSubscribing || details.isEnrolled) return;

    emit(state.copyWith(isSubscribing: true, clearSubscribeError: true));

    try {
      await _repository.subscribe(_courseId);
      if (isClosed) return;
      emit(
        state.copyWith(
          isSubscribing: false,
          details: details.copyWith(isEnrolled: true),
        ),
      );
    } on AppException catch (error) {
      if (isClosed) return;
      emit(state.copyWith(isSubscribing: false, subscribeError: error));
    } catch (_) {
      if (isClosed) return;
      emit(
        state.copyWith(
          isSubscribing: false,
          subscribeError: const AppException(ExceptionType.unknown),
        ),
      );
    }
  }
}
