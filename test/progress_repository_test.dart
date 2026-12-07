import 'package:code_zone/core/storage/local_storage.dart';
import 'package:code_zone/features/video_player/data/repositories/local_progress_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late LocalProgressRepository repository;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final storage = LocalStorage(await SharedPreferences.getInstance());
    repository = LocalProgressRepository(storage);
  });

  test('a lesson that was never watched starts from zero', () async {
    expect(await repository.getLastPosition('l1'), Duration.zero);
    expect(await repository.getCompletedLessonIds(), isEmpty);
  });

  test('the position is saved and read back', () async {
    await repository.savePosition('l1', const Duration(seconds: 42));

    expect(await repository.getLastPosition('l1'), const Duration(seconds: 42));
    expect(await repository.getLastPosition('l2'), Duration.zero);
  });

  test(
    'a finished lesson is completed and starts from the beginning',
    () async {
      await repository.savePosition('l1', const Duration(seconds: 100));
      await repository.markCompleted('l1');

      expect(await repository.getCompletedLessonIds(), {'l1'});
      expect(await repository.getLastPosition('l1'), Duration.zero);
    },
  );

  test('saving a position later keeps the lesson completed', () async {
    await repository.markCompleted('l1');
    await repository.savePosition('l1', const Duration(seconds: 10));

    expect(await repository.getCompletedLessonIds(), {'l1'});
    expect(await repository.getLastPosition('l1'), const Duration(seconds: 10));
  });
}
