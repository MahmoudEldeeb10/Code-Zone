import 'dart:convert';

import '../../../../core/storage/local_storage.dart';
import 'progress_repository.dart';

/// Keeps the progress on this device (SharedPreferences).
class LocalProgressRepository implements ProgressRepository {
  LocalProgressRepository(this._storage);

  final LocalStorage _storage;

  @override
  Future<Duration> getLastPosition(String lessonId) async {
    final int seconds = _read()[lessonId]?['position'] as int? ?? 0;
    return Duration(seconds: seconds);
  }

  @override
  Future<void> savePosition(String lessonId, Duration position) async {
    final Map<String, Map<String, dynamic>> data = _read();
    final Map<String, dynamic> entry = data[lessonId] ?? <String, dynamic>{};

    entry['position'] = position.inSeconds;
    data[lessonId] = entry;

    await _write(data);
  }

  @override
  Future<Set<String>> getCompletedLessonIds() async {
    return {
      for (final entry in _read().entries)
        if (entry.value['completed'] == true) entry.key,
    };
  }

  @override
  Future<void> markCompleted(String lessonId) async {
    final Map<String, Map<String, dynamic>> data = _read();
    final Map<String, dynamic> entry = data[lessonId] ?? <String, dynamic>{};

    entry['completed'] = true;
    // A finished lesson starts from the beginning next time.
    entry['position'] = 0;
    data[lessonId] = entry;

    await _write(data);
  }

  // ---------- Helpers ----------

  /// {lessonId: {position: seconds, completed: true/false}}
  Map<String, Map<String, dynamic>> _read() {
    final String? json = _storage.savedProgressJson;
    if (json == null) return {};

    final Map<String, dynamic> decoded =
        jsonDecode(json) as Map<String, dynamic>;

    return {
      for (final entry in decoded.entries)
        entry.key: Map<String, dynamic>.from(entry.value as Map),
    };
  }

  Future<void> _write(Map<String, Map<String, dynamic>> data) {
    return _storage.saveProgressJson(jsonEncode(data));
  }
}
