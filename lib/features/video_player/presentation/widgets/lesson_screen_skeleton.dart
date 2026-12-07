import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/skeleton.dart';

/// Grey placeholder with the same layout as the lesson screen (loading).
class LessonScreenSkeleton extends StatelessWidget {
  const LessonScreenSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: SkeletonPulse(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AspectRatio(
              aspectRatio: 16 / 9,
              child: SkeletonBox(height: double.infinity, radius: 0),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.screenPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SkeletonBox(width: 80, height: 12),
                  const SizedBox(height: AppSpacing.sm),
                  const SkeletonBox(width: 240, height: 24),
                  const SizedBox(height: AppSpacing.sm),
                  const SkeletonBox(height: 12),
                  const SizedBox(height: AppSpacing.sm),
                  const SkeletonBox(width: 220, height: 12),
                  const SizedBox(height: AppSpacing.xl),
                  const SkeletonBox(height: 48, radius: AppRadius.medium),
                  const SizedBox(height: AppSpacing.lg),
                  for (int i = 0; i < 3; i++)
                    const Padding(
                      padding: EdgeInsets.only(bottom: AppSpacing.sm),
                      child: SkeletonBox(height: 64, radius: AppRadius.medium),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
