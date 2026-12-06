import 'package:equatable/equatable.dart';

import 'course_model.dart';
import 'lesson_model.dart';

/// Everything the details screen needs: the course, its lessons, and whether
/// the current student is subscribed.
class CourseDetailsModel extends Equatable {
  const CourseDetailsModel({
    required this.course,
    required this.lessons,
    required this.isEnrolled,
  });

  final CourseModel course;
  final List<LessonModel> lessons;
  final bool isEnrolled;

  /// A lesson is open if the student is subscribed or the lesson is free.
  bool isLessonUnlocked(LessonModel lesson) => isEnrolled || lesson.isFree;

  CourseDetailsModel copyWith({bool? isEnrolled}) {
    return CourseDetailsModel(
      course: course,
      lessons: lessons,
      isEnrolled: isEnrolled ?? this.isEnrolled,
    );
  }

  /// NOTE: when the real backend is ready, these JSON keys may need changes.
  factory CourseDetailsModel.fromJson(Map<String, dynamic> json) {
    return CourseDetailsModel(
      course: CourseModel.fromJson(json['course'] as Map<String, dynamic>),
      lessons: [
        for (final item in json['lessons'] as List<dynamic>)
          LessonModel.fromJson(item as Map<String, dynamic>),
      ],
      isEnrolled: json['is_enrolled'] as bool? ?? false,
    );
  }

  @override
  List<Object?> get props => [course, lessons, isEnrolled];
}
