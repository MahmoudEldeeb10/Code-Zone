import 'lesson_video_player.dart';
import 'package_video_player.dart';

/// THE SWAP POINT for the video package: to use another package, return
/// your new player class here and nothing else in the app changes.
LessonVideoPlayer createLessonVideoPlayer() => PackageVideoPlayer();
