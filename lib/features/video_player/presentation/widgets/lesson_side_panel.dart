import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/duration_format.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theme/theme_extensions.dart';
import '../../../courses/data/models/lesson_model.dart';
import '../../../courses/presentation/widgets/lesson_tile.dart';
import '../cubit/lesson_state.dart';

/// The tabs under the video: the lessons list and "About the lesson".
class LessonSidePanel extends StatefulWidget {
  const LessonSidePanel({
    super.key,
    required this.state,
    required this.onLessonTap,
  });

  final LessonState state;
  final ValueChanged<LessonModel> onLessonTap;

  @override
  State<LessonSidePanel> createState() => _LessonSidePanelState();
}

class _LessonSidePanelState extends State<LessonSidePanel> {
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _TabSwitcher(
          labels: [l10n.tabLessons, l10n.tabAboutLesson],
          selectedIndex: _tabIndex,
          onChanged: (index) => setState(() => _tabIndex = index),
        ),
        const SizedBox(height: AppSpacing.lg),
        // Smooth fade when the tab changes.
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: KeyedSubtree(
            key: ValueKey(_tabIndex),
            child: _tabIndex == 0
                ? _LessonsTab(
                    state: widget.state,
                    onLessonTap: widget.onLessonTap,
                  )
                : _AboutTab(state: widget.state),
          ),
        ),
      ],
    );
  }
}

/// The two-part switch with the white selected pill.
class _TabSwitcher extends StatelessWidget {
  const _TabSwitcher({
    required this.labels,
    required this.selectedIndex,
    required this.onChanged,
  });

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.xs),
      decoration: BoxDecoration(
        color: colors.outline,
        borderRadius: BorderRadius.circular(AppRadius.medium),
      ),
      child: Row(
        children: [
          for (int i = 0; i < labels.length; i++)
            Expanded(
              child: _TabItem(
                label: labels[i],
                isSelected: i == selectedIndex,
                onTap: () => onChanged(i),
              ),
            ),
        ],
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  const _TabItem({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final BorderRadius radius = BorderRadius.circular(AppRadius.small);

    return Material(
      color: isSelected ? colors.surface : Colors.transparent,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
          child: Center(
            child: Text(
              label,
              style: context.text.labelMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: isSelected ? colors.primary : colors.onSurfaceVariant,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The list of lessons and the progress card.
class _LessonsTab extends StatelessWidget {
  const _LessonsTab({required this.state, required this.onLessonTap});

  final LessonState state;
  final ValueChanged<LessonModel> onLessonTap;

  @override
  Widget build(BuildContext context) {
    final details = state.details!;
    final List<LessonModel> lessons = state.lessons;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (int i = 0; i < lessons.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: LessonTile(
              number: i + 1,
              lesson: lessons[i],
              isLocked: !details.isLessonUnlocked(lessons[i]),
              isHighlighted: lessons[i].id == state.currentLessonId,
              isCompleted: state.completedLessonIds.contains(lessons[i].id),
              onTap: () => onLessonTap(lessons[i]),
            ),
          ),
        const SizedBox(height: AppSpacing.md),
        _ProgressCard(state: state),
      ],
    );
  }
}

/// "Your progress in the course" with a bar.
class _ProgressCard extends StatelessWidget {
  const _ProgressCard({required this.state});

  final LessonState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final int percent = (state.progress * 100).round();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.yourProgress,
                    style: context.text.titleMedium,
                  ),
                ),
                Text(
                  l10n.percentValue(percent),
                  style: context.text.titleMedium?.copyWith(
                    color: context.colors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.pill),
              child: LinearProgressIndicator(value: state.progress),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              l10n.completedLessonsOfTotal(
                state.completedCount,
                state.lessons.length,
              ),
              style: context.text.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

/// The lesson duration, the instructor and the course description.
class _AboutTab extends StatelessWidget {
  const _AboutTab({required this.state});

  final LessonState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final course = state.details!.course;
    final lesson = state.currentLesson;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              children: [
                if (lesson != null) ...[
                  _InfoRow(
                    icon: Icons.schedule_rounded,
                    label: l10n.lessonDuration,
                    value: l10n.durationText(lesson.durationMinutes),
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
                _InfoRow(
                  icon: Icons.person_outline_rounded,
                  label: l10n.instructorLabel,
                  value: course.instructorName,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(course.description, style: context.bodySecondary),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: context.colors.onSurfaceVariant),
        const SizedBox(width: AppSpacing.md),
        Text(label, style: context.text.bodySmall),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: context.text.bodyMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}
