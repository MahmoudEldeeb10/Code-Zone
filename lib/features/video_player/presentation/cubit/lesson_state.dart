import 'package:equatable/equatable.dart';

import '../../../../core/network/app_exception.dart';
import '../../../courses/data/models/course_details_model.dart';
import '../../../courses/data/models/lesson_model.dart';

enum LessonStatus { loading, success, failure }

class LessonState extends Equatable {
  const LessonState({
    this.status = LessonStatus.loading,
    this.details,
    this.currentLessonId,
    this.completedLessonIds = const {},
    this.startPosition = Duration.zero,
    this.error,
  });

  final LessonStatus status;

  /// The course and its lessons. Set when [status] is success.
  final CourseDetailsModel? details;

  /// The lesson shown in the player.
  final String? currentLessonId;

  /// All the lessons the student finished (from every course).
  final Set<String> completedLessonIds;

  /// Where the current lesson starts playing (the saved position).
  final Duration startPosition;

  /// Set when [status] is failure.
  final AppException? error;

  List<LessonModel> get lessons => details?.lessons ?? const [];

  LessonModel? get currentLesson {
    for (final LessonModel lesson in lessons) {
      if (lesson.id == currentLessonId) return lesson;
    }
    return null;
  }

  /// The order of the current lesson (1, 2, 3 ...). Zero if there is none.
  int get currentNumber {
    return lessons.indexWhere((lesson) => lesson.id == currentLessonId) + 1;
  }

  bool get isCurrentLocked {
    final CourseDetailsModel? details = this.details;
    final LessonModel? lesson = currentLesson;
    return details != null &&
        lesson != null &&
        !details.isLessonUnlocked(lesson);
  }

  /// How many lessons of THIS course are finished.
  int get completedCount {
    return lessons.where((l) => completedLessonIds.contains(l.id)).length;
  }

  /// From 0.0 to 1.0.
  double get progress {
    if (lessons.isEmpty) return 0;
    return completedCount / lessons.length;
  }

  LessonState copyWith({
    String? currentLessonId,
    Set<String>? completedLessonIds,
    Duration? startPosition,
  }) {
    return LessonState(
      status: status,
      details: details,
      currentLessonId: currentLessonId ?? this.currentLessonId,
      completedLessonIds: completedLessonIds ?? this.completedLessonIds,
      startPosition: startPosition ?? this.startPosition,
      error: error,
    );
  }

  @override
  List<Object?> get props => [
    status,
    details,
    currentLessonId,
    completedLessonIds,
    startPosition,
    error,
  ];
}
