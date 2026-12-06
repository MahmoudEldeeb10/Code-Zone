import 'package:code_zone/features/courses/data/models/course_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('fromJson reads all the fields', () {
    final course = CourseModel.fromJson({
      'id': 'c1',
      'title': 'Title',
      'description': 'Description',
      'category': 'bac2',
      'instructor_name': 'Eng. Ali',
      'instructor_title': 'Teacher',
      'price': 250, // An int must also work.
      'lessons_count': 4,
      'duration_minutes': 80,
      'preview_text': 'print("Hi")',
      'preview_subtext': null,
      'thumbnail_url': null,
    });

    expect(course.id, 'c1');
    expect(course.category, 'bac2');
    expect(course.price, 250.0);
    expect(course.lessonsCount, 4);
    expect(course.previewSubtext, isNull);
    expect(course.thumbnailUrl, isNull);
  });
}
