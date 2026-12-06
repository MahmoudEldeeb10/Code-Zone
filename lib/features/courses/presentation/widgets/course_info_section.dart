import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/duration_format.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theme/theme_extensions.dart';
import '../../data/models/course_details_model.dart';
import '../category_names.dart';
import 'course_thumbnail.dart';

/// Top part of the details screen: picture, grade, title, description and
/// instructor.
class CourseInfoSection extends StatelessWidget {
  const CourseInfoSection({super.key, required this.details});

  final CourseDetailsModel details;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final course = details.course;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CourseThumbnail(course: course, height: 180),
        const SizedBox(height: AppSpacing.lg),

        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            _Pill(label: l10n.categoryName(course.category)),
            if (details.isEnrolled)
              _Pill(
                label: l10n.subscribedBadge,
                isFilled: true,
                icon: Icons.check_rounded,
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),

        Text(course.title, style: context.text.headlineLarge),
        const SizedBox(height: AppSpacing.xs),
        Text(
          '${l10n.courseWithInstructor(course.instructorName)} • '
          '${l10n.lessonsCount(course.lessonsCount)} • '
          '${l10n.durationText(course.durationMinutes)}',
          style: context.text.bodySmall,
        ),
        const SizedBox(height: AppSpacing.lg),

        Text(course.description, style: context.bodySecondary),
        const SizedBox(height: AppSpacing.xxl),

        Text(l10n.aboutInstructor, style: context.text.titleLarge),
        const SizedBox(height: AppSpacing.md),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: context.colors.primaryContainer,
                  child: Icon(
                    Icons.person_rounded,
                    color: context.colors.primary,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        course.instructorName,
                        style: context.text.titleMedium,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        course.instructorTitle,
                        style: context.text.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Small rounded label (grade or "Subscribed").
class _Pill extends StatelessWidget {
  const _Pill({required this.label, this.isFilled = false, this.icon});

  final String label;
  final bool isFilled;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final Color background = isFilled
        ? colors.primary
        : colors.primaryContainer;
    final Color foreground = isFilled ? colors.onPrimary : colors.primary;
    final IconData? icon = this.icon;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: foreground),
            const SizedBox(width: AppSpacing.xs),
          ],
          Text(
            label,
            style: context.text.labelMedium?.copyWith(
              color: foreground,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
