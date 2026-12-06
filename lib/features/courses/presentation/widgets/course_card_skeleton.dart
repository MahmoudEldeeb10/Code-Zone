import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/skeleton.dart';

/// Grey placeholder with the same layout as [CourseCard] (shown while loading).
class CourseCardSkeleton extends StatelessWidget {
  const CourseCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SkeletonBox(height: 120, radius: AppRadius.medium),
            SizedBox(height: AppSpacing.md),
            SkeletonBox(width: 180, height: 18),
            SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                SkeletonBox(width: 120, height: 12),
                Spacer(),
                SkeletonBox(width: 60, height: 14),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
