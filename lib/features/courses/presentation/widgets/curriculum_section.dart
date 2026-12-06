import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theme/theme_extensions.dart';
import '../../data/models/course_details_model.dart';
import '../../data/models/lesson_model.dart';
import 'lesson_tile.dart';

/// The "Course content" title and the list of lessons.
class CurriculumSection extends StatelessWidget {
  const CurriculumSection({
    super.key,
    required this.details,
    required this.onLessonTap,
  });

  final CourseDetailsModel details;
  final ValueChanged<LessonModel> onLessonTap;

  @override
  Widget build(BuildContext context) {
    final List<LessonModel> lessons = details.lessons;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.l10n.courseContent, style: context.text.titleLarge),
        const SizedBox(height: AppSpacing.md),
        for (int i = 0; i < lessons.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: LessonTile(
              number: i + 1,
              lesson: lessons[i],
              isLocked: !details.isLessonUnlocked(lessons[i]),
              isHighlighted: i == 0,
              onTap: () => onLessonTap(lessons[i]),
            ),
          ),
      ],
    );
  }
}
