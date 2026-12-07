import 'package:equatable/equatable.dart';

import '../../../courses/data/models/course_model.dart';

/// One course the student subscribed to, with his progress in it.
class SubscriptionModel extends Equatable {
  const SubscriptionModel({
    required this.course,
    required this.startedAt,
    required this.expiresAt,
    required this.completedLessons,
    required this.totalLessons,
  });

  final CourseModel course;

  /// When the subscription started.
  final DateTime startedAt;

  /// When it renews (or ended, if this date is in the past).
  final DateTime expiresAt;

  final int completedLessons;
  final int totalLessons;

  /// True if the subscription has not ended at the moment [now].
  bool isActiveAt(DateTime now) => now.isBefore(expiresAt);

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
      startedAt: DateTime.parse(json['started_at'] as String),
      expiresAt: DateTime.parse(json['expires_at'] as String),
      completedLessons: json['completed_lessons'] as int,
      totalLessons: json['total_lessons'] as int,
    );
  }

  @override
  List<Object?> get props => [
    course,
    startedAt,
    expiresAt,
    completedLessons,
    totalLessons,
  ];
}
