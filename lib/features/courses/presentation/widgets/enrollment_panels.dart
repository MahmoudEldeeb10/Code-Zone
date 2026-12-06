import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/duration_format.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theme/theme_extensions.dart';
import '../../data/models/course_details_model.dart';

/// Bottom bar that holds the subscribe button (phones).
class SubscribeBar extends StatelessWidget {
  const SubscribeBar({super.key, required this.button});

  final Widget button;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.surface,
        border: Border(top: BorderSide(color: context.colors.outline)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: button,
      ),
    );
  }
}

/// Side card with the price, the button and the course facts
/// (tablet / desktop).
class SubscribeCard extends StatelessWidget {
  const SubscribeCard({super.key, required this.details, required this.button});

  final CourseDetailsModel details;
  final Widget button;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final course = details.course;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // The price is not needed once the student is subscribed.
            if (!details.isEnrolled) ...[
              Text(
                l10n.priceEgp(course.price),
                style: context.text.headlineLarge?.copyWith(
                  color: context.colors.primary,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
            ],
            button,
            const SizedBox(height: AppSpacing.xl),
            const Divider(),
            const SizedBox(height: AppSpacing.lg),
            _FactRow(
              icon: Icons.video_library_outlined,
              text: l10n.lessonsCount(course.lessonsCount),
            ),
            const SizedBox(height: AppSpacing.md),
            _FactRow(
              icon: Icons.schedule_rounded,
              text: l10n.durationText(course.durationMinutes),
            ),
          ],
        ),
      ),
    );
  }
}

class _FactRow extends StatelessWidget {
  const _FactRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: context.colors.onSurfaceVariant),
        const SizedBox(width: AppSpacing.md),
        Expanded(child: Text(text, style: context.text.bodyMedium)),
      ],
    );
  }
}
