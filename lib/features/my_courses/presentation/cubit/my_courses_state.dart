import 'package:equatable/equatable.dart';

import '../../../../core/network/app_exception.dart';
import '../../data/models/subscription_model.dart';

enum MyCoursesStatus { loading, success, failure }

class MyCoursesState extends Equatable {
  const MyCoursesState({
    this.status = MyCoursesStatus.loading,
    this.subscriptions = const [],
    this.now,
    this.error,
  });

  final MyCoursesStatus status;

  /// Active subscriptions first, then the ended ones.
  final List<SubscriptionModel> subscriptions;

  /// The moment the data was loaded (used to know what is still active).
  final DateTime? now;

  /// Set when [status] is failure.
  final AppException? error;

  bool isActive(SubscriptionModel subscription) {
    return subscription.isActiveAt(now ?? DateTime.now());
  }

  List<SubscriptionModel> get activeSubscriptions {
    return subscriptions.where(isActive).toList();
  }

  // The numbers of the green card count only the active subscriptions.
  int get activeCount => activeSubscriptions.length;

  int get completedLessons {
    return activeSubscriptions.fold(0, (sum, s) => sum + s.completedLessons);
  }

  int get totalLessons {
    return activeSubscriptions.fold(0, (sum, s) => sum + s.totalLessons);
  }

  MyCoursesState copyWith({
    MyCoursesStatus? status,
    List<SubscriptionModel>? subscriptions,
    DateTime? now,
    AppException? error,
  }) {
    return MyCoursesState(
      status: status ?? this.status,
      subscriptions: subscriptions ?? this.subscriptions,
      now: now ?? this.now,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [status, subscriptions, now, error];
}
