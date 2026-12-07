import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../player/lesson_video_player.dart';
import 'video_controls.dart';

/// The dark green box with the video and its controls on top.
class VideoSurface extends StatelessWidget {
  const VideoSurface({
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
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.videoBackground,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // The video (only when it is ready).
          Center(
            child: RepaintBoundary(
              child: ValueListenableBuilder<VideoPlaybackState>(
                valueListenable: player.state,
                builder: (context, state, _) {
                  return state.status == VideoStatus.ready
                      ? player.buildVideo()
                      : const SizedBox.shrink();
                },
              ),
            ),
          ),
          VideoControls(
            player: player,
            isFullscreen: isFullscreen,
            onToggleFullscreen: onToggleFullscreen,
            onRetry: onRetry,
          ),
        ],
      ),
    );
  }
}
