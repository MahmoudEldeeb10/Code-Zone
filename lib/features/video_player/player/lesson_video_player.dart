import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

enum VideoStatus { loading, ready, error }

/// What is happening in the player right now.
class VideoPlaybackState extends Equatable {
  const VideoPlaybackState({
    this.status = VideoStatus.loading,
    this.isPlaying = false,
    this.isBuffering = false,
    this.isCompleted = false,
    this.position = Duration.zero,
    this.duration = Duration.zero,
    this.speed = 1.0,
  });

  final VideoStatus status;
  final bool isPlaying;

  /// True while the video waits for more data from the internet.
  final bool isBuffering;

  /// True when the video reached its end.
  final bool isCompleted;

  final Duration position;
  final Duration duration;
  final double speed;

  @override
  List<Object?> get props => [
    status,
    isPlaying,
    isBuffering,
    isCompleted,
    position,
    duration,
    speed,
  ];
}

/// The only thing the app knows about video playback.
/// To use another video package, write a new class that implements this
/// interface and change `createLessonVideoPlayer` (player_factory.dart).
abstract class LessonVideoPlayer {
  /// Changes every time something happens (play, pause, new position, error).
  ValueListenable<VideoPlaybackState> get state;

  /// Loads the video from [url] and moves to [startAt].
  Future<void> initialize(String url, {Duration startAt = Duration.zero});

  Future<void> play();
  Future<void> pause();
  Future<void> seekTo(Duration position);
  Future<void> setSpeed(double speed);

  /// The widget that draws the video (it keeps the video's aspect ratio).
  Widget buildVideo();

  void dispose();
}
