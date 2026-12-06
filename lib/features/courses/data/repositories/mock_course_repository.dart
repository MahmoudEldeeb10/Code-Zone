import '../../../../core/network/app_exception.dart';
import '../models/course_category.dart';
import '../models/course_model.dart';
import 'course_repository.dart';

/// Fake courses used while there is no backend.
/// NOTE: the texts below are sample content. The real curriculum comes
/// from the backend later.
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
    // ---------- 2nd Baccalaureate ----------
    CourseModel(
      id: 'bac2-unit1',
      title: 'كورس الوحدة الأولى',
      description:
          'ابدأ أولى وحدات البرمجة للصف الثاني البكالوريا من الأساس، بشرح مبسّط وأمثلة عملية وتدريبات بعد كل درس.',
      category: CourseCategory.bac2,
      instructorName: 'م. محمد علي',
      instructorTitle: 'مدرّس برمجة',
      price: 250,
      lessonsCount: 4,
      durationMinutes: 80,
      previewText: 'print("Hello")',
      previewSubtext: 'أول سطر كود لك',
    ),
    CourseModel(
      id: 'bac2-unit2',
      title: 'كورس الوحدة الثانية',
      description:
          'كمّل رحلتك مع الوحدة التالية، وتعلّم كيف تجعل برنامجك يتخذ القرارات ويتعامل مع الشروط بثقة.',
      category: CourseCategory.bac2,
      instructorName: 'م. محمد علي',
      instructorTitle: 'مدرّس برمجة',
      price: 200,
      lessonsCount: 3,
      durationMinutes: 65,
      previewText: 'if x > 0:',
      previewSubtext: 'القرارات والشروط',
    ),

    // ---------- 1st Baccalaureate ----------
    CourseModel(
      id: 'bac1-unit1',
      title: 'كورس الوحدة الأولى',
      description:
          'أساسيات وحدتك الأولى للصف الأول البكالوريا، من الفكرة إلى الكود، مع مشاريع صغيرة تثبّت المعلومة.',
      category: CourseCategory.bac1,
      instructorName: 'م. سارة حسن',
      instructorTitle: 'مدرّسة برمجة',
      price: 220,
      lessonsCount: 5,
      durationMinutes: 95,
      previewText: 'for i in range(5):',
      previewSubtext: 'التكرار بالحلقات',
    ),
    CourseModel(
      id: 'bac1-unit2',
      title: 'كورس الوحدة الثانية',
      description:
          'تعمّق في الدوال وإعادة استخدام الكود لتكتب برامج أنظف وأسهل في التطوير.',
      category: CourseCategory.bac1,
      instructorName: 'م. سارة حسن',
      instructorTitle: 'مدرّسة برمجة',
      price: 180,
      lessonsCount: 6,
      durationMinutes: 110,
      previewText: 'def greet():',
      previewSubtext: 'الدوال وإعادة استخدام الكود',
    ),

    // ---------- Preparatory ----------
    CourseModel(
      id: 'prep3-unit1',
      title: 'كورس الوحدة الأولى',
      description:
          'تعرّف على عالم البرمجة وابنِ فهمك للمتغيرات والعمليات بأسلوب سهل ومشوّق.',
      category: CourseCategory.prep3,
      instructorName: 'م. أحمد سمير',
      instructorTitle: 'مدرّس برمجة',
      price: 150,
      lessonsCount: 5,
      durationMinutes: 90,
      previewText: 'x = 5',
      previewSubtext: 'المتغيرات والعمليات',
    ),
    CourseModel(
      id: 'prep2-unit1',
      title: 'كورس الوحدة الأولى',
      description:
          'تعلّم تفكير الخوارزميات وحوّل الأفكار اليومية إلى خطوات يفهمها الكمبيوتر.',
      category: CourseCategory.prep2,
      instructorName: 'م. منى خالد',
      instructorTitle: 'مدرّسة برمجة',
      price: 130,
      lessonsCount: 4,
      durationMinutes: 70,
      previewText: 'Algorithm',
      previewSubtext: 'من الفكرة إلى الخطوات',
    ),
    CourseModel(
      id: 'prep1-unit1',
      title: 'كورس الوحدة الأولى',
      description:
          'أولى خطواتك في عالم البرمجة بأنشطة بسيطة وأمثلة ممتعة تناسب المبتدئين.',
      category: CourseCategory.prep1,
      instructorName: 'م. يوسف إبراهيم',
      instructorTitle: 'مدرّس برمجة',
      price: 120,
      lessonsCount: 4,
      durationMinutes: 60,
      previewText: '</>',
      previewSubtext: 'أولى خطواتك في البرمجة',
    ),
  ];
}
