import 'package:equatable/equatable.dart';

import '../../../courses/data/models/course_model.dart';

/// One course the student bought, with his progress in it.
/// A purchase never expires, so there is no end date here.
class SubscriptionModel extends Equatable {
  const SubscriptionModel({
    required this.course,
    required this.purchasedAt,
    required this.completedLessons,
    required this.totalLessons,
  });

  final CourseModel course;

  /// When the student bought the course.
  final DateTime purchasedAt;

  final int completedLessons;
  final int totalLessons;

  /// From 0.0 to 1.0.
  double get progress {
    if (totalLessons == 0) return 0;
    return completedLessons / totalLessons;
  }

  int get percent => (progress * 100).round();

  bool get isStarted => completedLessons > 0;

  bool get isFinished => totalLessons > 0 && completedLessons >= totalLessons;

  /// NOTE: when the real backend is ready, these JSON keys may need changes.
  factory SubscriptionModel.fromJson(Map<String, dynamic> json) {
    return SubscriptionModel(
      course: CourseModel.fromJson(json['course'] as Map<String, dynamic>),
      purchasedAt: DateTime.parse(json['purchased_at'] as String),
      completedLessons: json['completed_lessons'] as int,
      totalLessons: json['total_lessons'] as int,
    );
  }

  @override
  List<Object?> get props => [
    course,
    purchasedAt,
    completedLessons,
    totalLessons,
  ];
}
