import 'package:equatable/equatable.dart';

/// One lesson (one video) inside a course.
class LessonModel extends Equatable {
  const LessonModel({
    required this.id,
    required this.title,
    required this.description,
    required this.durationMinutes,
    required this.videoUrl,
    this.isFree = false,
  });

  final String id;
  final String title;
  final String description;
  final int durationMinutes;

  /// Address of the video to stream.
  final String videoUrl;

  /// A free lesson can be watched without subscribing.
  final bool isFree;

  /// NOTE: when the real backend is ready, these JSON keys may need changes.
  factory LessonModel.fromJson(Map<String, dynamic> json) {
    return LessonModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      durationMinutes: json['duration_minutes'] as int,
      videoUrl: json['video_url'] as String,
      isFree: json['is_free'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'duration_minutes': durationMinutes,
      'video_url': videoUrl,
      'is_free': isFree,
    };
  }

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    durationMinutes,
    videoUrl,
    isFree,
  ];
}
