import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/course_model.dart';
import '../models/lesson_model.dart';

/// Converts a Firestore course document to our models.
/// The document id is the course id, and the lessons are a list inside the
/// same document (so one read gives us the course AND its lessons).
CourseModel courseFromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
  return CourseModel.fromJson({...doc.data()!, 'id': doc.id});
}

List<LessonModel> lessonsFromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
  final List<dynamic> items = doc.data()?['lessons'] as List<dynamic>? ?? [];

  return [
    for (final item in items)
      LessonModel.fromJson(Map<String, dynamic>.from(item as Map)),
  ];
}
