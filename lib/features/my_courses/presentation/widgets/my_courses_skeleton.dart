import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/skeleton.dart';

/// Grey placeholder with the same layout as the screen (while loading).
class MyCoursesSkeleton extends StatelessWidget {
  const MyCoursesSkeleton({super.key, required this.columns});

  final int columns;

  @override
  Widget build(BuildContext context) {
    return SkeletonPulse(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SkeletonBox(height: 110, radius: AppRadius.large),
          const SizedBox(height: AppSpacing.xxl),
          const SkeletonBox(width: 140, height: 20),
          const SizedBox(height: AppSpacing.md),
          if (columns == 1) ...const [
            _CardSkeleton(),
            SizedBox(height: AppSpacing.lg),
            _CardSkeleton(),
          ] else
            const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _CardSkeleton()),
                SizedBox(width: AppSpacing.lg),
                Expanded(child: _CardSkeleton()),
              ],
            ),
        ],
      ),
    );
  }
}

class _CardSkeleton extends StatelessWidget {
  const _CardSkeleton();

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SkeletonBox(width: 70, height: 12),
            SizedBox(height: AppSpacing.sm),
            SkeletonBox(width: 180, height: 20),
            SizedBox(height: AppSpacing.md),
            SkeletonBox(width: 220, height: 12),
            SizedBox(height: AppSpacing.md),
            SkeletonBox(width: 200, height: 12),
            SizedBox(height: AppSpacing.sm),
            SkeletonBox(height: 6, radius: AppRadius.pill),
            SizedBox(height: AppSpacing.lg),
            SkeletonBox(height: 48, radius: AppRadius.medium),
          ],
        ),
      ),
    );
  }
}
