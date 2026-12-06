import 'package:equatable/equatable.dart';

import '../../../../core/network/app_exception.dart';
import '../../data/models/course_details_model.dart';

enum CourseDetailsStatus { loading, success, failure }

class CourseDetailsState extends Equatable {
  const CourseDetailsState({
    this.status = CourseDetailsStatus.loading,
    this.details,
    this.error,
    this.isSubscribing = false,
    this.subscribeError,
  });

  final CourseDetailsStatus status;

  /// Set when [status] is success.
  final CourseDetailsModel? details;

  /// Set when [status] is failure (the page could not load).
  final AppException? error;

  /// True while the subscribe request is running.
  final bool isSubscribing;

  /// Set when the subscribe request failed.
  final AppException? subscribeError;

  CourseDetailsState copyWith({
    CourseDetailsModel? details,
    bool? isSubscribing,
    AppException? subscribeError,
    bool clearSubscribeError = false,
  }) {
    return CourseDetailsState(
      status: status,
      details: details ?? this.details,
      error: error,
      isSubscribing: isSubscribing ?? this.isSubscribing,
      subscribeError: clearSubscribeError
          ? null
          : (subscribeError ?? this.subscribeError),
    );
  }

  @override
  List<Object?> get props => [
    status,
    details,
    error,
    isSubscribing,
    subscribeError,
  ];
}
