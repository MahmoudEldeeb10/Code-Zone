import 'dart:convert';

import '../../../../core/storage/local_storage.dart';

/// The fake "subscriptions table" kept on this device (mock only).
/// The real backend will keep the subscriptions on the server.
class MockEnrollments {
  MockEnrollments(this._storage);

  final LocalStorage _storage;

  /// {courseId: the date the subscription started}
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

  /// Starts (or renews) the subscription from now.
  Future<void> subscribe(String courseId) {
    final Map<String, DateTime> all = readAll();
    all[courseId] = DateTime.now();

    return _storage.saveEnrollmentsJson(
      jsonEncode({
        for (final entry in all.entries)
          entry.key: entry.value.toIso8601String(),
      }),
    );
  }

  /// A subscription lasts one month.
  static DateTime expiryOf(DateTime startedAt) {
    return DateTime(
      startedAt.year,
      startedAt.month + 1, // Month 13 becomes January of the next year.
      startedAt.day,
      startedAt.hour,
      startedAt.minute,
    );
  }

  /// True if the course was subscribed and the month has not ended yet.
  bool isActive(String courseId) {
    final DateTime? startedAt = readAll()[courseId];
    return startedAt != null && DateTime.now().isBefore(expiryOf(startedAt));
  }
}
