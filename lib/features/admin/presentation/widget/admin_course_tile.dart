import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theme/theme_extensions.dart';
import '../../../courses/presentation/category_names.dart';
import '../../data/models/admin_course_model.dart';

/// One course in the teacher panel, with its publish switch.
class AdminCourseTile extends StatelessWidget {
  const AdminCourseTile({
    super.key,
    required this.item,
    required this.onPublishedChanged,
  });

  final AdminCourseModel item;
  final ValueChanged<bool> onPublishedChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final course = item.course;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(course.title, style: context.text.titleMedium),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    '${l10n.categoryName(course.category)} • '
                    '${l10n.priceEgp(course.price)} • '
                    '${l10n.lessonsCount(course.lessonsCount)}',
                    style: context.text.bodySmall,
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Switch(value: item.published, onChanged: onPublishedChanged),
                Text(
                  item.published ? l10n.adminPublished : l10n.adminDraft,
                  style: context.text.bodySmall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
