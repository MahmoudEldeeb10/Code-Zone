import 'dart:convert';

import '../../../../core/storage/local_storage.dart';

/// The fake "purchases table" kept on this device (mock only).
/// The real backend will keep the purchases on the server.
class MockEnrollments {
  MockEnrollments(this._storage);

  final LocalStorage _storage;

  /// {courseId: the date the course was bought}
  Map<String, DateTime> readAll() {
    final String? json = _storage.savedEnrollmentsJson;
    if (json == null) return {};

    final Map<String, dynamic> decoded =
        jsonDecode(json) as Map<String, dynamic>;
    return {
      for (final entry in decoded.entries)
        entry.key: DateTime.parse(entry.value as String),
    };
  }

  /// Saves the purchase. Buying the same course twice keeps the first date.
  Future<void> subscribe(String courseId) {
    final Map<String, DateTime> all = readAll();
    all.putIfAbsent(courseId, DateTime.now);

    return _storage.saveEnrollmentsJson(
      jsonEncode({
        for (final entry in all.entries)
          entry.key: entry.value.toIso8601String(),
      }),
    );
  }

  /// A purchase never expires: bought once means open forever.
  bool isPurchased(String courseId) => readAll().containsKey(courseId);
}