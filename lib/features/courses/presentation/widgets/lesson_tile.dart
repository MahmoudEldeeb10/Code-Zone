import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/duration_format.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theme/theme_extensions.dart';
import '../../data/models/lesson_model.dart';

/// One row in a list of lessons.
class LessonTile extends StatelessWidget {
  const LessonTile({
    super.key,
    required this.number,
    required this.lesson,
    required this.isLocked,
    required this.isHighlighted,
    required this.onTap,
    this.isCompleted = false,
  });

  /// The lesson order (1, 2, 3 ...).
  final int number;
  final LessonModel lesson;
  final bool isLocked;

  /// The highlighted row (light green) is the lesson to watch.
  final bool isHighlighted;

  /// A finished lesson shows a check mark.
  final bool isCompleted;

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.medium),
      side: BorderSide(
        color: isHighlighted ? Colors.transparent : colors.outline,
      ),
    );

    final IconData icon = isLocked
        ? Icons.lock_outline_rounded
        : (isCompleted ? Icons.check_circle_rounded : Icons.play_arrow_rounded);

    return Material(
      color: isHighlighted ? colors.primaryContainer : colors.surface,
      shape: shape,
      clipBehavior: Clip.antiAlias, // Keeps the ripple inside the corners.
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              _NumberBadge(number: number, isLocked: isLocked),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      lesson.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      context.l10n.durationText(lesson.durationMinutes),
                      style: context.text.bodySmall,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Icon(
                icon,
                color: isLocked ? colors.onSurfaceVariant : colors.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The small square with the lesson number.
class _NumberBadge extends StatelessWidget {
  const _NumberBadge({required this.number, required this.isLocked});

  final int number;
  final bool isLocked;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      width: 32,
      height: 32,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isLocked ? colors.outline : colors.primary,
        borderRadius: BorderRadius.circular(AppRadius.small),
      ),
      child: Text(
        '$number',
        style: context.text.labelMedium?.copyWith(
          fontWeight: FontWeight.w700,
          color: isLocked ? colors.onSurfaceVariant : colors.onPrimary,
        ),
      ),
    );
  }
}
