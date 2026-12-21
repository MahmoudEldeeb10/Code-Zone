import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/network/app_exception.dart';
import '../../../../core/network/firebase_error_mapper.dart';
import 'local_progress_repository.dart';
import 'progress_repository.dart';

/// The student's progress.
///
/// - The finished lessons are saved in Firestore, in ONE document:
///   users/{uid}/progress/completed_lessons  ->  { lesson_ids: [...] }
///   (so any screen needs only one read to know all the finished lessons).
/// - "Where I stopped in the video" is saved on this device only. The player
///   saves it every few seconds, and Firestore would charge for every write.
class FirestoreProgressRepository implements ProgressRepository {
  FirestoreProgressRepository({
    required LocalProgressRepository localRepository,
    FirebaseAuth? auth,
    FirebaseFirestore? firestore,
  }) : _local = localRepository,
       _auth = auth ?? FirebaseAuth.instance,
       _firestore = firestore ?? FirebaseFirestore.instance;

  final LocalProgressRepository _local;
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  DocumentReference<Map<String, dynamic>> _completedDoc() {
    final User? user = _auth.currentUser;
    if (user == null) throw const AppException(ExceptionType.unauthorized);

    return _firestore
        .collection('users')
        .doc(user.uid)
        .collection('progress')
        .doc('completed_lessons');
  }

  // ---------- Video position (on this device) ----------

  @override
  Future<Duration> getLastPosition(String lessonId) {
    return _local.getLastPosition(lessonId);
  }

  @override
  Future<void> savePosition(String lessonId, Duration position) {
    return _local.savePosition(lessonId, position);
  }

  // ---------- Finished lessons (Firestore) ----------

  @override
  Future<Set<String>> getCompletedLessonIds() {
    return guardFirebase(() async {
      final snapshot = await _completedDoc().get();
      final List<dynamic> ids =
          snapshot.data()?['lesson_ids'] as List<dynamic>? ?? [];

      return {for (final id in ids) id as String};
    });
  }

  @override
  Future<void> markCompleted(String lessonId) {
    return guardFirebase(() async {
      // arrayUnion adds the id only if it is not there yet.
      await _completedDoc().set({
        'lesson_ids': FieldValue.arrayUnion([lessonId]),
      }, SetOptions(merge: true));

      // A finished lesson starts from the beginning next time.
      await _local.savePosition(lessonId, Duration.zero);
    });
  }
}
