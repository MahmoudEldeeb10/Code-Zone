import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theme/theme_extensions.dart';
import '../../../courses/data/models/lesson_model.dart';

/// Lesson number, title and description under the video.
class LessonHeader extends StatelessWidget {
  const LessonHeader({
    super.key,
    required this.number,
    required this.total,
    required this.lesson,
  });

  final int number;
  final int total;
  final LessonModel lesson;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.l10n.lessonNumberOfTotal(number, total),
          style: context.text.bodySmall,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(lesson.title, style: context.text.headlineMedium),
        const SizedBox(height: AppSpacing.sm),
        Text(lesson.description, style: context.bodySecondary),
      ],
    );
  }
}
