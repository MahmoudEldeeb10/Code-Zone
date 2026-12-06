import 'dart:convert';

import '../../../../core/network/app_exception.dart';
import '../../../../core/storage/local_storage.dart';
import '../models/course_category.dart';
import '../models/course_details_model.dart';
import '../models/course_model.dart';
import '../models/lesson_model.dart';
import 'course_repository.dart';

/// Fake courses used while there is no backend.
/// NOTE: the texts below are sample content. The real curriculum comes
/// from the backend later.
class MockCourseRepository implements CourseRepository {
  MockCourseRepository(
    this._storage, {
    this.delay = const Duration(milliseconds: 800),
  });

  final LocalStorage _storage;

  /// Fake network time. Tests pass Duration.zero to run fast.
  final Duration delay;

  /// Set it to true (temporarily) to see the error screens.
  static bool simulateError = false;

  @override
  Future<List<CourseModel>> getCourses() async {
    await Future<void>.delayed(delay);
    if (simulateError) throw const AppException(ExceptionType.noInternet);
    return _courses;
  }

  @override
  Future<CourseDetailsModel> getCourseDetails(String courseId) async {
    await Future<void>.delayed(delay);
    if (simulateError) throw const AppException(ExceptionType.noInternet);

    final CourseModel? course = _findCourse(courseId);
    if (course == null) throw const AppException(ExceptionType.server);

    return CourseDetailsModel(
      course: course,
      lessons: _buildLessons(course),
      isEnrolled: _readEnrollments().containsKey(courseId),
    );
  }

  @override
  Future<void> subscribe(String courseId) async {
    await Future<void>.delayed(delay);
    if (simulateError) throw const AppException(ExceptionType.noInternet);

    // Saves {courseId: date of subscription}.
    final Map<String, String> enrollments = _readEnrollments();
    enrollments[courseId] = DateTime.now().toIso8601String();
    await _storage.saveEnrollmentsJson(jsonEncode(enrollments));
  }

  // ---------- Helpers ----------

  CourseModel? _findCourse(String courseId) {
    for (final CourseModel course in _courses) {
      if (course.id == courseId) return course;
    }
    return null;
  }

  Map<String, String> _readEnrollments() {
    final String? json = _storage.savedEnrollmentsJson;
    if (json == null) return {};
    return Map<String, String>.from(jsonDecode(json) as Map);
  }

  /// Creates the lessons of a course from the titles below.
  /// The first lesson of every course is free.
  List<LessonModel> _buildLessons(CourseModel course) {
    final List<String> titles = _lessonTitles[course.id] ?? const [];

    return [
      for (int i = 0; i < titles.length; i++)
        LessonModel(
          id: '${course.id}-lesson-${i + 1}',
          title: titles[i],
          description:
              'في هذا الدرس: ${titles[i]}. شرح مبسّط بالأمثلة مع تدريب لتثبيت المعلومة.',
          durationMinutes: course.durationMinutes ~/ titles.length,
          videoUrl: _sampleVideos[i % _sampleVideos.length],
          isFree: i == 0,
        ),
    ];
  }

  /// Short sample videos from the official Flutter docs (for testing only).
  static const List<String> _sampleVideos = [
    'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
    'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
  ];

  static const Map<String, List<String>> _lessonTitles = {
    'bac2-unit1': [
      'مقدمة في البرمجة وكتابة أول برنامج',
      'المتغيرات وأنواع البيانات',
      'العمليات الحسابية والمنطقية',
      'تطبيقات ومراجعة شاملة',
    ],
    'bac2-unit2': [
      'مقدمة في اتخاذ القرارات',
      'جملة if وجملة else',
      'الشروط المركّبة',
    ],
    'bac1-unit1': [
      'ما هي الحلقات التكرارية؟',
      'حلقة for',
      'حلقة while',
      'الحلقات المتداخلة',
      'مشروع صغير للمراجعة',
    ],
    'bac1-unit2': [
      'مقدمة في الدوال',
      'المعاملات والقيم المُرجَعة',
      'نطاق المتغيرات',
      'الدوال المدمجة',
      'كتابة دوال قابلة لإعادة الاستخدام',
      'مراجعة وتطبيقات',
    ],
    'prep3-unit1': [
      'أهلاً بك في عالم البرمجة',
      'ما هو المتغير؟',
      'القيم والأنواع',
      'العمليات الحسابية',
      'تدريبات ومراجعة',
    ],
    'prep2-unit1': [
      'ما هي الخوارزمية؟',
      'ترتيب الخطوات',
      'رسم خريطة التدفق',
      'تدريبات ومراجعة',
    ],
    'prep1-unit1': [
      'أول لقاء مع الكمبيوتر',
      'كيف يفهم الكمبيوتر الأوامر؟',
      'أول نشاط برمجي',
      'مراجعة وأنشطة',
    ],
  };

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
