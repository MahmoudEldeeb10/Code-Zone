import 'package:equatable/equatable.dart';

import '../../../../core/network/app_exception.dart';
import '../../data/models/course_category.dart';
import '../../data/models/course_model.dart';

enum CoursesStatus { loading, success, failure }

class CoursesState extends Equatable {
  const CoursesState({
    this.status = CoursesStatus.loading,
    this.courses = const [],
    this.query = '',
    this.categoryKey = CourseCategory.all,
    this.error,
  });

  final CoursesStatus status;

  /// All the courses we loaded (before search and filter).
  final List<CourseModel> courses;

  final String query;
  final String categoryKey;

  /// Set when [status] is failure.
  final AppException? error;

  /// The courses that match the search text and the selected category.
  List<CourseModel> get visibleCourses {
    final String text = query.trim().toLowerCase();

    return courses.where((course) {
      final bool categoryMatches =
          categoryKey == CourseCategory.all || course.category == categoryKey;

      final bool textMatches =
          text.isEmpty ||
          course.title.toLowerCase().contains(text) ||
          course.instructorName.toLowerCase().contains(text) ||
          course.description.toLowerCase().contains(text);

      return categoryMatches && textMatches;
    }).toList();
  }

  CoursesState copyWith({
    CoursesStatus? status,
    List<CourseModel>? courses,
    String? query,
    String? categoryKey,
    AppException? error,
  }) {
    return CoursesState(
      status: status ?? this.status,
      courses: courses ?? this.courses,
      query: query ?? this.query,
      categoryKey: categoryKey ?? this.categoryKey,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [status, courses, query, categoryKey, error];
}
