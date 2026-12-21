import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/network/firebase_error_mapper.dart';
import '../../../courses/data/repositories/course_doc_mapper.dart';
import '../models/admin_course_model.dart';
import 'admin_repository.dart';

/// The teacher panel data from Firestore.
/// The Firestore rules decide who can really write, not this class.
class FirestoreAdminRepository implements AdminRepository {
  FirestoreAdminRepository({FirebaseAuth? auth, FirebaseFirestore? firestore})
    : _auth = auth ?? FirebaseAuth.instance,
      _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  @override
  Future<bool> isAdmin() {
    return guardFirebase(() async {
      final User? user = _auth.currentUser;
      if (user == null) return false;

      // The account is a teacher when a document admins/{uid} exists.
      final doc = await _firestore.collection('admins').doc(user.uid).get();
      return doc.exists;
    });
  }

  @override
  Future<List<AdminCourseModel>> getCourses() {
    return guardFirebase(() async {
      final snapshot = await _firestore.collection('courses').get();

      final List<AdminCourseModel> items = [
        for (final doc in snapshot.docs)
          AdminCourseModel(
            course: courseFromDoc(doc),
            published: doc.data()['published'] == true,
            order: (doc.data()['order'] as num?)?.toInt() ?? 0,
          ),
      ];

      items.sort((a, b) => a.order.compareTo(b.order));
      return items;
    });
  }

  @override
  Future<void> setPublished(String courseId, bool published) {
    return guardFirebase(() async {
      await _firestore.collection('courses').doc(courseId).update({
        'published': published,
      });
    });
  }
}
