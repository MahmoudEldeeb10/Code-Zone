import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/skeleton.dart';

/// Grey placeholder with the same layout as the details page (while loading).
class CourseDetailsSkeleton extends StatelessWidget {
  const CourseDetailsSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.screenPadding),
      child: SkeletonPulse(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SkeletonBox(height: 180, radius: AppRadius.medium),
            const SizedBox(height: AppSpacing.lg),
            const SkeletonBox(width: 90, height: 26, radius: AppRadius.pill),
            const SizedBox(height: AppSpacing.md),
            const SkeletonBox(width: 240, height: 28),
            const SizedBox(height: AppSpacing.sm),
            const SkeletonBox(width: 200, height: 12),
            const SizedBox(height: AppSpacing.lg),
            const SkeletonBox(height: 12),
            const SizedBox(height: AppSpacing.sm),
            const SkeletonBox(height: 12),
            const SizedBox(height: AppSpacing.sm),
            const SkeletonBox(width: 260, height: 12),
            const SizedBox(height: AppSpacing.xxl),
            const SkeletonBox(width: 140, height: 20),
            const SizedBox(height: AppSpacing.md),
            for (int i = 0; i < 4; i++)
              const Padding(
                padding: EdgeInsets.only(bottom: AppSpacing.sm),
                child: SkeletonBox(height: 64, radius: AppRadius.medium),
              ),
          ],
        ),
      ),
    );
  }
}
