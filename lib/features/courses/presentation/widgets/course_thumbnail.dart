import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/theme_extensions.dart';
import '../../data/models/course_category.dart';
import '../../data/models/course_model.dart';

/// The course picture. If the course has no image (or it fails to load),
/// a colored box with the preview text is shown, like the design.
class CourseThumbnail extends StatelessWidget {
  const CourseThumbnail({super.key, required this.course, this.height = 120});

  final CourseModel course;
  final double height;

  @override
  Widget build(BuildContext context) {
    final String? imageUrl = course.thumbnailUrl;

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.medium),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: imageUrl == null
            ? _TextPreview(course: course)
            : CachedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.cover,
                placeholder: (context, url) {
                  return ColoredBox(color: context.colors.primaryContainer);
                },
                errorWidget: (context, url, error) {
                  return _TextPreview(course: course);
                },
              ),
      ),
    );
  }
}

class _TextPreview extends StatelessWidget {
  const _TextPreview({required this.course});

  final CourseModel course;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    // Science courses use the orange tone, the others use green.
    final bool isScience = course.category == CourseCategory.science;
    final Color background = isScience
        ? colors.tertiaryContainer
        : colors.primaryContainer;
    final Color foreground = isScience ? colors.tertiary : colors.primary;

    final String? subtext = course.previewSubtext;

    return ColoredBox(
      color: background,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              course.previewText,
              textAlign: TextAlign.center,
              textDirection: _directionFor(course.previewText),
              style: context.text.headlineMedium?.copyWith(color: foreground),
            ),
            if (subtext != null) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(
                subtext,
                textAlign: TextAlign.center,
                textDirection: _directionFor(subtext),
                style: context.text.bodySmall?.copyWith(color: foreground),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Formulas such as (x + 1)² must be written left-to-right even in an Arabic
/// screen, or the brackets flip. Arabic text keeps the normal direction.
TextDirection? _directionFor(String text) {
  final bool hasArabic = RegExp(r'[\u0600-\u06FF]').hasMatch(text);
  return hasArabic ? null : TextDirection.ltr;
}
