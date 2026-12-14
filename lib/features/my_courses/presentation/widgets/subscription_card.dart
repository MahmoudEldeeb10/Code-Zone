import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theme/theme_extensions.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../courses/presentation/category_names.dart';
import '../../data/models/subscription_model.dart';

/// One bought course: grade, lifetime access note, progress and the button.
class SubscriptionCard extends StatelessWidget {
  const SubscriptionCard({
    super.key,
    required this.subscription,
    required this.onPressed,
  });

  final SubscriptionModel subscription;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final course = subscription.course;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.categoryName(course.category),
              style: context.text.bodySmall?.copyWith(
                color: context.colors.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(course.title, style: context.text.titleLarge),
            const SizedBox(height: AppSpacing.sm),
            Text(l10n.lifetimeAccess, style: context.text.bodySmall),
            const SizedBox(height: AppSpacing.md),
            Text(_progressText(l10n), style: context.text.bodySmall),
            const SizedBox(height: AppSpacing.sm),
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.pill),
              child: LinearProgressIndicator(value: subscription.progress),
            ),
            const SizedBox(height: AppSpacing.lg),
            SizedBox(
              width: double.infinity,
              child: FilledButton.tonal(
                onPressed: onPressed,
                child: Text(_buttonLabel(l10n)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// "Completed 1 of 4 lessons • 25%"  or  "3 lessons waiting • Not started".
  String _progressText(AppLocalizations l10n) {
    if (subscription.isFinished) {
      return '${l10n.allLessonsCompleted} • ${l10n.percentValue(100)}';
    }
    if (subscription.isStarted) {
      return '${l10n.completedLessonsOfTotal(subscription.completedLessons, subscription.totalLessons)} • ${l10n.percentValue(subscription.percent)}';
    }
    return '${l10n.lessonsWaiting(subscription.totalLessons)} • '
        '${l10n.notStartedYet}';
  }

  String _buttonLabel(AppLocalizations l10n) {
    if (subscription.isFinished) return l10n.reviewCourse;
    if (subscription.isStarted) return l10n.continueLearning;
    return l10n.startFirstLesson;
  }
}
