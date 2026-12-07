import 'package:flutter/material.dart';

import '../../player/lesson_video_player.dart';
import 'video_surface.dart';

/// The page that shows the same player on the whole screen.
/// Closing it (button or back) goes back to the lesson.
class FullscreenVideoPage extends StatelessWidget {
  const FullscreenVideoPage({
    super.key,
    required this.player,
    required this.onRetry,
  });

  final LessonVideoPlayer player;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: VideoSurface(
          player: player,
          isFullscreen: true,
          onToggleFullscreen: () => Navigator.of(context).pop(),
          onRetry: onRetry,
        ),
      ),
    );
  }
}
