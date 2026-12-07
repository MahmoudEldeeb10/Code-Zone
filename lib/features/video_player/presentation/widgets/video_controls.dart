import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/utils/clock_format.dart';
import '../../player/lesson_video_player.dart';

/// The buttons on top of the video. It only talks to [LessonVideoPlayer],
/// so it works with any video package.
class VideoControls extends StatefulWidget {
  const VideoControls({
    super.key,
    required this.player,
    required this.isFullscreen,
    required this.onToggleFullscreen,
    required this.onRetry,
  });

  final LessonVideoPlayer player;
  final bool isFullscreen;
  final VoidCallback onToggleFullscreen;
  final VoidCallback onRetry;

  @override
  State<VideoControls> createState() => _VideoControlsState();
}

class _VideoControlsState extends State<VideoControls> {
  static const Duration _hideAfter = Duration(seconds: 3);
  static const List<double> _speeds = [0.75, 1.0, 1.25, 1.5, 2.0];

  bool _visible = true;
  Timer? _hideTimer;

  /// The slider value while the student is dragging it (milliseconds).
  double? _dragMillis;

  @override
  void dispose() {
    _hideTimer?.cancel();
    super.dispose();
  }

  /// Shows the controls and hides them again after a few seconds.
  void _showAndRestartTimer() {
    _hideTimer?.cancel();
    if (!_visible) setState(() => _visible = true);

    _hideTimer = Timer(_hideAfter, () {
      if (mounted) setState(() => _visible = false);
    });
  }

  void _toggleVisibility() {
    if (_visible) {
      _hideTimer?.cancel();
      setState(() => _visible = false);
    } else {
      _showAndRestartTimer();
    }
  }

  Future<void> _togglePlay(VideoPlaybackState state) async {
    if (state.isPlaying) {
      await widget.player.pause();
    } else {
      await widget.player.play();
    }
    _showAndRestartTimer();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<VideoPlaybackState>(
      valueListenable: widget.player.state,
      builder: (context, state, _) {
        switch (state.status) {
          case VideoStatus.loading:
            return const Center(
              child: CircularProgressIndicator(color: Colors.white),
            );
          case VideoStatus.error:
            return _ErrorOverlay(onRetry: widget.onRetry);
          case VideoStatus.ready:
            return _buildReady(context, state);
        }
      },
    );
  }

  Widget _buildReady(BuildContext context, VideoPlaybackState state) {
    // The controls always show while the video is paused.
    final bool showControls = _visible || !state.isPlaying;

    return Stack(
      fit: StackFit.expand,
      children: [
        // Tap anywhere on the video to show or hide the controls.
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _toggleVisibility,
        ),

        if (state.isBuffering)
          const IgnorePointer(
            child: Center(
              child: CircularProgressIndicator(color: Colors.white),
            ),
          ),

        IgnorePointer(
          ignoring: !showControls,
          child: AnimatedOpacity(
            opacity: showControls ? 1 : 0,
            duration: const Duration(milliseconds: 200),
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (!state.isBuffering)
                  Center(
                    child: _PlayButton(
                      isPlaying: state.isPlaying,
                      isCompleted: state.isCompleted,
                      onPressed: () => _togglePlay(state),
                    ),
                  ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: _buildBottomBar(context, state),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomBar(BuildContext context, VideoPlaybackState state) {
    final double maxMillis = math.max(
      state.duration.inMilliseconds.toDouble(),
      1,
    );
    final double value =
        (_dragMillis ?? state.position.inMilliseconds.toDouble())
            .clamp(0.0, maxMillis)
            .toDouble();
    final Duration shownPosition = Duration(milliseconds: value.round());

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [Colors.black.withValues(alpha: 0.6), Colors.transparent],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          AppSpacing.xl,
          AppSpacing.md,
          AppSpacing.xs,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                trackHeight: 4,
                activeTrackColor: AppColors.videoProgress,
                inactiveTrackColor: Colors.white30,
                thumbColor: Colors.white,
                overlayColor: Colors.white24,
                thumbShape: const RoundSliderThumbShape(
                  enabledThumbRadius: 6,
                  elevation: 0,
                  pressedElevation: 0,
                ),
                overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
              ),
              child: Slider(
                value: value,
                max: maxMillis,
                onChanged: (newValue) {
                  _hideTimer?.cancel(); // Do not hide while dragging.
                  setState(() => _dragMillis = newValue);
                },
                onChangeEnd: (newValue) {
                  widget.player.seekTo(
                    Duration(milliseconds: newValue.round()),
                  );
                  setState(() => _dragMillis = null);
                  _showAndRestartTimer();
                },
              ),
            ),
            Row(
              children: [
                // The time is always written left-to-right: "03:24 / 15:00".
                Text(
                  '${formatClock(shownPosition)} / ${formatClock(state.duration)}',
                  textDirection: TextDirection.ltr,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: Colors.white),
                ),
                const Spacer(),
                _buildSpeedButton(context, state),
                IconButton(
                  onPressed: widget.onToggleFullscreen,
                  color: Colors.white,
                  icon: Icon(
                    widget.isFullscreen
                        ? Icons.fullscreen_exit_rounded
                        : Icons.fullscreen_rounded,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpeedButton(BuildContext context, VideoPlaybackState state) {
    return PopupMenuButton<double>(
      initialValue: state.speed,
      onSelected: (speed) {
        widget.player.setSpeed(speed);
        _showAndRestartTimer();
      },
      itemBuilder: (context) {
        return [
          for (final double speed in _speeds)
            PopupMenuItem(value: speed, child: Text(_speedLabel(speed))),
        ];
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.sm,
        ),
        child: Text(
          _speedLabel(state.speed),
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

  /// 1.0 -> "1x", 1.5 -> "1.5x"
  String _speedLabel(double speed) {
    final String number = speed == speed.roundToDouble()
        ? speed.toInt().toString()
        : '$speed';
    return '${number}x';
  }
}

/// The big white round play / pause button.
class _PlayButton extends StatelessWidget {
  const _PlayButton({
    required this.isPlaying,
    required this.isCompleted,
    required this.onPressed,
  });

  final bool isPlaying;
  final bool isCompleted;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final IconData icon = isCompleted
        ? Icons.replay_rounded
        : (isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded);

    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed,
        child: SizedBox(
          width: 64,
          height: 64,
          child: Icon(
            icon,
            size: 36,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
      ),
    );
  }
}

/// Shown when the video cannot be played.
class _ErrorOverlay extends StatelessWidget {
  const _ErrorOverlay({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Center(
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.error_outline_rounded,
                color: Colors.white,
                size: 40,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                l10n.videoLoadError,
                textAlign: TextAlign.center,
                style: textTheme.titleMedium?.copyWith(color: Colors.white),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                l10n.videoLoadErrorMessage,
                textAlign: TextAlign.center,
                style: textTheme.bodySmall?.copyWith(color: Colors.white70),
              ),
              const SizedBox(height: AppSpacing.md),
              FilledButton.tonal(onPressed: onRetry, child: Text(l10n.retry)),
            ],
          ),
        ),
      ),
    );
  }
}
