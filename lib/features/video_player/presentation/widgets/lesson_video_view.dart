import 'package:flutter/material.dart';

import '../../../../core/platform/screen_mode.dart';
import '../../../courses/data/models/lesson_model.dart';
import '../../player/lesson_video_player.dart';
import '../../player/player_factory.dart';
import 'fullscreen_video_page.dart';
import 'video_surface.dart';

/// Plays one lesson. It creates the player, saves the position and reports
/// when the lesson is finished. Give it a key with the lesson id so a new
/// player is created for every lesson.
class LessonVideoView extends StatefulWidget {
  const LessonVideoView({
    super.key,
    required this.lesson,
    required this.startAt,
    required this.onPositionChanged,
    required this.onCompleted,
  });

  final LessonModel lesson;

  /// Where to start (the last saved position).
  final Duration startAt;

  /// Called every few seconds with the current position, so it can be saved.
  final ValueChanged<Duration> onPositionChanged;

  /// Called once when the student watched most of the lesson.
  final VoidCallback onCompleted;

  @override
  State<LessonVideoView> createState() => _LessonVideoViewState();
}

class _LessonVideoViewState extends State<LessonVideoView> {
  static const Duration _saveEvery = Duration(seconds: 5);

  late final LessonVideoPlayer _player = createLessonVideoPlayer();

  Duration _lastSaved = Duration.zero;
  bool _wasPlaying = false;
  bool _completedReported = false;

  @override
  void initState() {
    super.initState();
    _lastSaved = widget.startAt;
    _player.state.addListener(_onPlaybackChanged);
    _start();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // The tab of this screen is hidden (the student opened another tab):
    // stop the video, so the sound does not continue in the background.
    if (!TickerMode.valuesOf(context).enabled) _player.pause();
  }

  /// Loads the video. Also used by the retry button.
  void _start() {
    _player.initialize(widget.lesson.videoUrl, startAt: _lastSaved);
  }

  void _onPlaybackChanged() {
    final VideoPlaybackState state = _player.state.value;
    if (state.status != VideoStatus.ready || _completedReported) return;

    // 1) The lesson is finished when 90% of it was watched.
    final bool watchedMost =
        state.duration > Duration.zero &&
        state.position >= state.duration * 0.9;
    if (state.isCompleted || watchedMost) {
      _completedReported = true;
      widget.onCompleted();
      return;
    }

    // 2) Save the position every few seconds and when the student pauses.
    final bool justPaused = _wasPlaying && !state.isPlaying;
    _wasPlaying = state.isPlaying;
    final bool timeToSave = (state.position - _lastSaved).abs() >= _saveEvery;

    if (justPaused || timeToSave) {
      _lastSaved = state.position;
      widget.onPositionChanged(state.position);
    }
  }

  Future<void> _openFullscreen() async {
    await enterFullscreenMode();
    if (!mounted) return;

    // The same player is shown on a page that covers the whole screen.
    await Navigator.of(context, rootNavigator: true).push(
      MaterialPageRoute<void>(
        fullscreenDialog: true,
        builder: (context) {
          return FullscreenVideoPage(player: _player, onRetry: _start);
        },
      ),
    );

    // The page was closed: go back to the normal screen.
    await exitFullscreenMode();
  }

  @override
  void dispose() {
    // Save where the student stopped (unless the lesson was finished).
    final VideoPlaybackState state = _player.state.value;
    if (state.status == VideoStatus.ready && !_completedReported) {
      widget.onPositionChanged(state.position);
    }

    _player.state.removeListener(_onPlaybackChanged);
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return VideoSurface(
      player: _player,
      isFullscreen: false,
      onToggleFullscreen: _openFullscreen,
      onRetry: _start,
    );
  }
}
