import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theme/theme_extensions.dart';

/// The big green card with the two numbers.
class StatsCard extends StatelessWidget {
  const StatsCard({
    super.key,
    required this.coursesCount,
    required this.completedLessons,
    required this.totalLessons,
  });

  final int coursesCount;
  final int completedLessons;
  final int totalLessons;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;

    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.xl,
        horizontal: AppSpacing.lg,
      ),
      decoration: BoxDecoration(
        color: colors.primary,
        borderRadius: BorderRadius.circular(AppRadius.large),
      ),
      // IntrinsicHeight lets the divider be as tall as the numbers.
      child: IntrinsicHeight(
        child: Row(
          children: [
            Expanded(
              child: _Stat(
                value: '$coursesCount',
                label: l10n.statCoursesPurchased,
              ),
            ),
            VerticalDivider(
              width: 1,
              thickness: 1,
              color: colors.onPrimary.withValues(alpha: 0.3),
            ),
            Expanded(
              child: _Stat(
                value: l10n.completedOfTotal(completedLessons, totalLessons),
                label: l10n.statLessonsCompleted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final Color color = context.colors.onPrimary;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // scaleDown shrinks long numbers instead of cutting them.
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            value,
            style: context.text.headlineLarge?.copyWith(
              color: color,
              fontSize: 32,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          label,
          textAlign: TextAlign.center,
          style: context.text.bodySmall?.copyWith(
            color: color.withValues(alpha: 0.85),
          ),
        ),
      ],
    );
  }
}
