import 'dart:math' as math;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/network/app_exception.dart';
import '../../../../core/network/firebase_error_mapper.dart';
import '../../../courses/data/repositories/course_doc_mapper.dart';
import '../../../video_player/data/repositories/progress_repository.dart';
import '../models/subscription_model.dart';
import 'my_courses_repository.dart';

/// The courses the student bought, from Firestore.
/// Reads: all his purchase documents + the matching course documents.
class FirestoreMyCoursesRepository implements MyCoursesRepository {
  FirestoreMyCoursesRepository({
    required ProgressRepository progressRepository,
    FirebaseAuth? auth,
    FirebaseFirestore? firestore,
  }) : _progress = progressRepository,
       _auth = auth ?? FirebaseAuth.instance,
       _firestore = firestore ?? FirebaseFirestore.instance;

  final ProgressRepository _progress;
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  // Firestore allows at most 30 ids in one "whereIn" query.
  static const int _maxIdsPerQuery = 30;

  @override
  Future<List<SubscriptionModel>> getSubscriptions() {
    return guardFirebase(() async {
      final User? user = _auth.currentUser;
      if (user == null) throw const AppException(ExceptionType.unauthorized);

      // 1) The purchases of this student.
      final purchases = await _firestore
          .collection('users')
          .doc(user.uid)
          .collection('purchases')
          .get();
      if (purchases.docs.isEmpty) return [];

      final Map<String, DateTime> purchasedAt = {
        for (final doc in purchases.docs)
          doc.id:
              (doc.data()['purchased_at'] as Timestamp?)?.toDate() ??
              DateTime.now(),
      };

      // 2) The courses he bought (in groups of 30).
      final List<String> ids = purchasedAt.keys.toList();
      final List<DocumentSnapshot<Map<String, dynamic>>> courseDocs = [];
      for (int i = 0; i < ids.length; i += _maxIdsPerQuery) {
        final List<String> group = ids.sublist(
          i,
          math.min(i + _maxIdsPerQuery, ids.length),
        );
        final snapshot = await _firestore
            .collection('courses')
            .where(FieldPath.documentId, whereIn: group)
            .get();
        courseDocs.addAll(snapshot.docs);
      }

      // 3) The progress (for now it is saved on this device).
      final Set<String> completed = await _progress.getCompletedLessonIds();

      return [
        for (final doc in courseDocs)
          _buildSubscription(doc, purchasedAt[doc.id]!, completed),
      ];
    });
  }

  SubscriptionModel _buildSubscription(
    DocumentSnapshot<Map<String, dynamic>> doc,
    DateTime purchasedAt,
    Set<String> completed,
  ) {
    final lessons = lessonsFromDoc(doc);

    return SubscriptionModel(
      course: courseFromDoc(doc),
      purchasedAt: purchasedAt,
      totalLessons: lessons.length,
      completedLessons: lessons.where((l) => completed.contains(l.id)).length,
    );
  }
}
