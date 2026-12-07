import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/router/app_routes.dart';

/// Shown instead of the video when the lesson is locked
/// (the student opened its address without subscribing).
class LockedLessonView extends StatelessWidget {
  const LockedLessonView({super.key, required this.courseId});

  final String courseId;

  void _goToCourse(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.courseDetails(courseId));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return ColoredBox(
      color: AppColors.videoBackground,
      child: Center(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.lock_outline_rounded,
                  color: Colors.white,
                  size: 40,
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  l10n.lessonLockedTitle,
                  textAlign: TextAlign.center,
                  style: textTheme.titleMedium?.copyWith(color: Colors.white),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  l10n.lessonLockedMessage,
                  textAlign: TextAlign.center,
                  style: textTheme.bodySmall?.copyWith(color: Colors.white70),
                ),
                const SizedBox(height: AppSpacing.md),
                FilledButton.tonal(
                  onPressed: () => _goToCourse(context),
                  child: Text(l10n.goToCourse),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
