import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/network/app_exception.dart';
import '../../data/models/subscription_model.dart';
import '../../data/repositories/my_courses_repository.dart';
import 'my_courses_state.dart';

/// Loads the courses the student bought, with his progress.
class MyCoursesCubit extends Cubit<MyCoursesState> {
  MyCoursesCubit(this._repository) : super(const MyCoursesState());

  final MyCoursesRepository _repository;

  /// Used for the first load, retry, pull-to-refresh, and every time the
  /// student comes back to this tab.
  Future<void> loadSubscriptions() async {
    final bool hasData = state.status == MyCoursesStatus.success;

    // The skeleton shows only the first time. A reload keeps the old data.
    if (!hasData) emit(state.copyWith(status: MyCoursesStatus.loading));

    try {
      final List<SubscriptionModel> list = await _repository.getSubscriptions();
      if (isClosed) return;

      emit(
        MyCoursesState(
          status: MyCoursesStatus.success,
          subscriptions: _sorted(list),
        ),
      );
    } on AppException catch (error) {
      if (isClosed || hasData) return; // A failed reload keeps the old data.
      emit(state.copyWith(status: MyCoursesStatus.failure, error: error));
    } catch (_) {
      if (isClosed || hasData) return;
      emit(
        state.copyWith(
          status: MyCoursesStatus.failure,
          error: const AppException(ExceptionType.unknown),
        ),
      );
    }
  }

  /// The most recently bought course comes first.
  List<SubscriptionModel> _sorted(List<SubscriptionModel> list) {
    final List<SubscriptionModel> sorted = [...list];
    sorted.sort((a, b) => b.purchasedAt.compareTo(a.purchasedAt));
    return sorted;
  }
}
