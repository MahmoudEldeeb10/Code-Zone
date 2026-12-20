import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/network/app_exception.dart';
import '../../../../core/network/firebase_error_mapper.dart';
import '../models/course_details_model.dart';
import '../models/course_model.dart';
import 'course_doc_mapper.dart';
import 'course_repository.dart';

/// Real courses from Firestore.
///
/// courses/{courseId}                      the course + its lessons list
/// users/{uid}/purchases/{courseId}        one document per bought course
class FirestoreCourseRepository implements CourseRepository {
  FirestoreCourseRepository({FirebaseAuth? auth, FirebaseFirestore? firestore})
    : _auth = auth ?? FirebaseAuth.instance,
      _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _courses {
    return _firestore.collection('courses');
  }

  DocumentReference<Map<String, dynamic>> _purchaseDoc(String courseId) {
    final User? user = _auth.currentUser;
    if (user == null) throw const AppException(ExceptionType.unauthorized);

    return _firestore
        .collection('users')
        .doc(user.uid)
        .collection('purchases')
        .doc(courseId);
  }

  @override
  Future<List<CourseModel>> getCourses() {
    return guardFirebase(() async {
      // One query = one read per course.
      final snapshot = await _courses.where('published', isEqualTo: true).get();

      // We sort here (not in the query) to avoid creating an index.
      final docs = [...snapshot.docs]
        ..sort((a, b) => _orderOf(a).compareTo(_orderOf(b)));

      return [for (final doc in docs) courseFromDoc(doc)];
    });
  }

  @override
  Future<CourseDetailsModel> getCourseDetails(String courseId) {
    return guardFirebase(() async {
      // Start both reads together so we do not wait twice.
      final courseFuture = _courses.doc(courseId).get();
      final purchaseFuture = _purchaseDoc(courseId).get();

      final courseDoc = await courseFuture;
      final purchaseDoc = await purchaseFuture;

      if (!courseDoc.exists) throw const AppException(ExceptionType.server);

      return CourseDetailsModel(
        course: courseFromDoc(courseDoc),
        lessons: lessonsFromDoc(courseDoc),
        isEnrolled: purchaseDoc.exists,
      );
    });
  }

  /// TEMPORARY (development): the "Buy" button writes the purchase directly.
  /// When the payment is ready, a Cloud Function will create the purchase
  /// after the payment succeeds, and this method will start the payment.
  @override
  Future<void> subscribe(String courseId) {
    return guardFirebase(() async {
      final doc = _purchaseDoc(courseId);

      // Buying twice keeps the first purchase.
      final existing = await doc.get();
      if (existing.exists) return;

      await doc.set({
        'purchased_at': FieldValue.serverTimestamp(),
        'dev_grant': true,
      });
    });
  }

  int _orderOf(DocumentSnapshot<Map<String, dynamic>> doc) {
    return (doc.data()?['order'] as num?)?.toInt() ?? 0;
  }
}
