import 'package:equatable/equatable.dart';

/// A course as shown in the courses list.
class CourseModel extends Equatable {
  const CourseModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.instructorName,
    required this.instructorTitle,
    required this.price,
    required this.lessonsCount,
    required this.durationMinutes,
    required this.previewText,
    this.previewSubtext,
    this.thumbnailUrl,
  });

  final String id;
  final String title;
  final String description;

  /// A key from [CourseCategory], for example 'math'.
  final String category;

  final String instructorName;
  final String instructorTitle;

  /// Price in Egyptian pounds.
  final double price;

  final int lessonsCount;
  final int durationMinutes;

  /// Text drawn on the thumbnail when there is no image (like a formula).
  final String previewText;
  final String? previewSubtext;

  /// Real image address. If null, the text preview is used.
  final String? thumbnailUrl;

  /// NOTE: when the real backend is ready, these JSON keys may need changes.
  factory CourseModel.fromJson(Map<String, dynamic> json) {
    return CourseModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      category: json['category'] as String,
      instructorName: json['instructor_name'] as String,
      instructorTitle: json['instructor_title'] as String,
      price: (json['price'] as num).toDouble(),
      lessonsCount: json['lessons_count'] as int,
      durationMinutes: json['duration_minutes'] as int,
      previewText: json['preview_text'] as String,
      previewSubtext: json['preview_subtext'] as String?,
      thumbnailUrl: json['thumbnail_url'] as String?,
    );
  }

  /// Used to write the course to Firestore. The id is the document id.
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'category': category,
      'instructor_name': instructorName,
      'instructor_title': instructorTitle,
      'price': price,
      'lessons_count': lessonsCount,
      'duration_minutes': durationMinutes,
      'preview_text': previewText,
      'preview_subtext': previewSubtext,
      'thumbnail_url': thumbnailUrl,
    };
  }

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    category,
    instructorName,
    instructorTitle,
    price,
    lessonsCount,
    durationMinutes,
    previewText,
    previewSubtext,
    thumbnailUrl,
  ];
}
