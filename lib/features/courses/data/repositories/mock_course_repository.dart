import '../../../../core/network/app_exception.dart';
import '../models/course_category.dart';
import '../models/course_model.dart';
import 'course_repository.dart';

/// Fake courses used while there is no backend.
class MockCourseRepository implements CourseRepository {
  MockCourseRepository({this.delay = const Duration(milliseconds: 800)});

  /// Fake network time. Tests pass Duration.zero to run fast.
  final Duration delay;

  /// Set it to true (temporarily) to see the error screen.
  static bool simulateError = false;

  @override
  Future<List<CourseModel>> getCourses() async {
    await Future<void>.delayed(delay);
    if (simulateError) throw const AppException(ExceptionType.noInternet);
    return _courses;
  }

  static const List<CourseModel> _courses = [
    CourseModel(
      id: 'math-basics',
      title: 'أساسيات الرياضيات',
      description:
          'ابدأ من الأساس وافهم الجبر والمعادلات خطوة بخطوة، مع أمثلة محلولة وتمارين عملية في كل درس.',
      category: CourseCategory.math,
      instructorName: 'د. محمد علي',
      instructorTitle: 'مدرّس رياضيات',
      price: 250,
      lessonsCount: 4,
      durationMinutes: 80,
      previewText: 'x² + 2x + 1',
      previewSubtext: '(x + 1)²',
    ),
    CourseModel(
      id: 'physics-basics',
      title: 'مبادئ الفيزياء',
      description:
          'تعرّف على قوانين الحركة والقوة بأسلوب مبسّط وتجارب من الحياة اليومية.',
      category: CourseCategory.science,
      instructorName: 'د. سارة حسن',
      instructorTitle: 'مدرّسة فيزياء',
      price: 200,
      lessonsCount: 3,
      durationMinutes: 65,
      previewText: 'F = m × a',
      previewSubtext: 'الخطوة الأولى لفهم الحركة',
    ),
    CourseModel(
      id: 'chemistry-intro',
      title: 'مقدمة في الكيمياء',
      description:
          'رحلة في عالم الذرات والعناصر والتفاعلات الكيميائية مع شرح مرئي لكل مفهوم.',
      category: CourseCategory.science,
      instructorName: 'د. أحمد سمير',
      instructorTitle: 'مدرّس كيمياء',
      price: 220,
      lessonsCount: 5,
      durationMinutes: 95,
      previewText: 'H₂O',
      previewSubtext: 'عالم الذرات والجزيئات',
    ),
    CourseModel(
      id: 'english-grammar',
      title: 'قواعد اللغة الإنجليزية',
      description:
          'ابنِ جملك بثقة وتعلّم أهم القواعد الإنجليزية مع أمثلة من المحادثات اليومية.',
      category: CourseCategory.languages,
      instructorName: 'أ. منى خالد',
      instructorTitle: 'مدرّسة لغة إنجليزية',
      price: 180,
      lessonsCount: 6,
      durationMinutes: 110,
      previewText: 'Aa',
      previewSubtext: 'ابنِ جملك بثقة',
    ),
    CourseModel(
      id: 'arabic-grammar',
      title: 'النحو العربي المبسّط',
      description:
          'اكتسب أساسيات النحو من الفعل والفاعل إلى الجملة الاسمية بأسلوب سهل وتطبيقات كثيرة.',
      category: CourseCategory.languages,
      instructorName: 'أ. يوسف إبراهيم',
      instructorTitle: 'مدرّس لغة عربية',
      price: 150,
      lessonsCount: 5,
      durationMinutes: 100,
      previewText: 'كَتَبَ',
      previewSubtext: 'الفعل والفاعل',
    ),
  ];
}
