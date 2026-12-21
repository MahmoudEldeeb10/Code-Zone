import 'package:equatable/equatable.dart';

import '../../../courses/data/models/course_model.dart';

/// A course as the teacher sees it: the course plus its admin-only fields.
class AdminCourseModel extends Equatable {
  const AdminCourseModel({
    required this.course,
    required this.published,
    required this.order,
  });

  final CourseModel course;

  /// Students see the course only when it is published.
  final bool published;

  /// The place of the course in the list (the smaller number comes first).
  final int order;

  AdminCourseModel copyWith({bool? published}) {
    return AdminCourseModel(
      course: course,
      published: published ?? this.published,
      order: order,
    );
  }

  @override
  List<Object?> get props => [course, published, order];
}
