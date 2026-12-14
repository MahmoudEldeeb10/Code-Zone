import 'package:equatable/equatable.dart';

import '../../../../core/network/app_exception.dart';
import '../../data/models/subscription_model.dart';

enum MyCoursesStatus { loading, success, failure }

class MyCoursesState extends Equatable {
  const MyCoursesState({
    this.status = MyCoursesStatus.loading,
    this.subscriptions = const [],
    this.error,
  });

  final MyCoursesStatus status;

  /// The bought courses, the newest purchase first.
  final List<SubscriptionModel> subscriptions;

  /// Set when [status] is failure.
  final AppException? error;

  // The numbers of the green card.
  int get coursesCount => subscriptions.length;

  int get completedLessons {
    return subscriptions.fold(0, (sum, s) => sum + s.completedLessons);
  }

  int get totalLessons {
    return subscriptions.fold(0, (sum, s) => sum + s.totalLessons);
  }

  MyCoursesState copyWith({
    MyCoursesStatus? status,
    List<SubscriptionModel>? subscriptions,
    AppException? error,
  }) {
    return MyCoursesState(
      status: status ?? this.status,
      subscriptions: subscriptions ?? this.subscriptions,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [status, subscriptions, error];
}
