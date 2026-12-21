import 'package:equatable/equatable.dart';

import '../../../../core/network/app_exception.dart';
import '../../data/models/admin_course_model.dart';

enum AdminCoursesStatus { loading, success, failure }

class AdminCoursesState extends Equatable {
  const AdminCoursesState({
    this.status = AdminCoursesStatus.loading,
    this.items = const [],
    this.error,
  });

  final AdminCoursesStatus status;
  final List<AdminCourseModel> items;

  /// Set when [status] is failure.
  final AppException? error;

  AdminCoursesState copyWith({
    AdminCoursesStatus? status,
    List<AdminCourseModel>? items,
    AppException? error,
  }) {
    return AdminCoursesState(
      status: status ?? this.status,
      items: items ?? this.items,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [status, items, error];
}
