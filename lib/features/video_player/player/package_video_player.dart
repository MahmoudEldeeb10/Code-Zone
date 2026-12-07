import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:video_player/video_player.dart';

import 'lesson_video_player.dart';

/// [LessonVideoPlayer] built on the `video_player` package.
class PackageVideoPlayer implements LessonVideoPlayer {
  final ValueNotifier<VideoPlaybackState> _state = ValueNotifier(
    const VideoPlaybackState(),
  );

  VideoPlayerController? _controller;
  bool _isDisposed = false;

  @override
  ValueListenable<VideoPlaybackState> get state => _state;

  @override
  Future<void> initialize(
    String url, {
    Duration startAt = Duration.zero,
  }) async {
    await _releaseController(); // Used again after an error (retry).
    if (_isDisposed) return;

    _state.value = const VideoPlaybackState(); // Loading.

    final VideoPlayerController controller = VideoPlayerController.networkUrl(
      Uri.parse(url),
    );
    _controller = controller;
    controller.addListener(_onControllerChanged);

    try {
      await controller.initialize();
      // Stop if we were closed or replaced while loading.
      if (_isDisposed || _controller != controller) return;

      if (startAt > Duration.zero) await controller.seekTo(startAt);
      _onControllerChanged();
    } catch (_) {
      if (_isDisposed || _controller != controller) return;
      _state.value = const VideoPlaybackState(status: VideoStatus.error);
    }
  }

  /// Copies what the package says into our own [VideoPlaybackState].
  void _onControllerChanged() {
    final VideoPlayerController? controller = _controller;
    if (controller == null || _isDisposed) return;

    final VideoPlayerValue value = controller.value;

    if (value.hasError) {
      _state.value = const VideoPlaybackState(status: VideoStatus.error);
      return;
    }
    if (!value.isInitialized) return;

    _state.value = VideoPlaybackState(
      status: VideoStatus.ready,
      isPlaying: value.isPlaying,
      isBuffering: value.isBuffering,
      isCompleted: value.isCompleted,
      position: value.position,
      duration: value.duration,
      speed: value.playbackSpeed,
    );
  }

  @override
  Future<void> play() async {
    final VideoPlayerController? controller = _controller;
    if (controller == null) return;

    // At the end of the video, "play" means "watch again".
    if (controller.value.isCompleted) await controller.seekTo(Duration.zero);
    await controller.play();
  }

  @override
  Future<void> pause() async {
    await _controller?.pause();
  }

  @override
  Future<void> seekTo(Duration position) async {
    await _controller?.seekTo(position);
  }

  @override
  Future<void> setSpeed(double speed) async {
    await _controller?.setPlaybackSpeed(speed);
  }

  @override
  Widget buildVideo() {
    final VideoPlayerController? controller = _controller;
    if (controller == null || !controller.value.isInitialized) {
      return const SizedBox.shrink();
    }

    return AspectRatio(
      aspectRatio: controller.value.aspectRatio,
      child: VideoPlayer(controller),
    );
  }

  Future<void> _releaseController() async {
    final VideoPlayerController? controller = _controller;
    _controller = null;
    if (controller == null) return;

    controller.removeListener(_onControllerChanged);
    await controller.dispose();
  }

  @override
  void dispose() {
    _isDisposed = true;
    unawaited(_releaseController());
    _state.dispose();
  }
}
