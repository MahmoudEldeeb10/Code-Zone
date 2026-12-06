import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/error_messages.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/utils/app_snackbar.dart';
import '../../../../core/widgets/message_view.dart';
import '../../../../core/widgets/skeleton.dart';
import '../../data/models/course_model.dart';
import '../cubit/courses_cubit.dart';
import '../cubit/courses_state.dart';
import 'course_card.dart';
import 'course_card_skeleton.dart';

/// The part of the screen that depends on the loaded data.
/// It is a sliver, so it must be placed inside a CustomScrollView.
class CoursesList extends StatelessWidget {
  const CoursesList({super.key});

  @override
  Widget build(BuildContext context) {
    // SliverLayoutBuilder gives the real width we have, so the number of
    // columns depends on the available space and not on the device type.
    return SliverLayoutBuilder(
      builder: (context, constraints) {
        final int columns = _columnsFor(constraints.crossAxisExtent);

        return BlocBuilder<CoursesCubit, CoursesState>(
          builder: (context, state) => _buildContent(context, state, columns),
        );
      },
    );
  }

  Widget _buildContent(BuildContext context, CoursesState state, int columns) {
    final l10n = context.l10n;

    switch (state.status) {
      case CoursesStatus.loading:
        return SliverToBoxAdapter(child: _CourseSkeletons(columns: columns));

      case CoursesStatus.failure:
        return SliverFillRemaining(
          hasScrollBody: false,
          child: MessageView(
            icon: Icons.wifi_off_rounded,
            title: l10n.loadErrorTitle,
            message: state.error?.localized(l10n),
            actionLabel: l10n.retry,
            onAction: () => context.read<CoursesCubit>().loadCourses(),
          ),
        );

      case CoursesStatus.success:
        final List<CourseModel> courses = state.visibleCourses;

        if (courses.isEmpty) {
          // Nothing at all, or nothing that matches the search / filter.
          final bool noCoursesAtAll = state.courses.isEmpty;
          return SliverFillRemaining(
            hasScrollBody: false,
            child: MessageView(
              icon: Icons.search_off_rounded,
              title: noCoursesAtAll
                  ? l10n.emptyCoursesTitle
                  : l10n.emptySearchTitle,
              message: noCoursesAtAll
                  ? l10n.emptyCoursesMessage
                  : l10n.emptySearchMessage,
            ),
          );
        }

        return _buildCourses(context, courses, columns);
    }
  }

  Widget _buildCourses(
    BuildContext context,
    List<CourseModel> courses,
    int columns,
  ) {
    // TODO(4B): open the course details screen instead of this message.
    void openCourse(CourseModel course) {
      showAppSnackBar(context, context.l10n.comingSoon);
    }

    Widget buildCard(BuildContext context, int index) {
      final CourseModel course = courses[index];
      return CourseCard(
        key: ValueKey(course.id),
        course: course,
        onTap: () => openCourse(course),
      );
    }

    // Phone: one column list.
    if (columns == 1) {
      return SliverList.separated(
        itemCount: courses.length,
        itemBuilder: buildCard,
        separatorBuilder: (context, index) {
          return const SizedBox(height: AppSpacing.lg);
        },
      );
    }

    // Tablet / desktop: grid.
    return SliverGrid.builder(
      gridDelegate: _gridDelegate(columns),
      itemCount: courses.length,
      itemBuilder: buildCard,
    );
  }
}

/// How many columns fit in [width].
int _columnsFor(double width) {
  if (width >= 960) return 3;
  if (width >= 600) return 2;
  return 1;
}

SliverGridDelegate _gridDelegate(int columns) {
  return SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: columns,
    crossAxisSpacing: AppSpacing.lg,
    mainAxisSpacing: AppSpacing.lg,
    mainAxisExtent: 290, // Fixed card height inside the grid.
  );
}

/// A few grey cards that pulse while the courses are loading.
class _CourseSkeletons extends StatelessWidget {
  const _CourseSkeletons({required this.columns});

  final int columns;

  @override
  Widget build(BuildContext context) {
    return SkeletonPulse(
      child: columns == 1
          ? const Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(bottom: AppSpacing.lg),
                  child: CourseCardSkeleton(),
                ),
                Padding(
                  padding: EdgeInsets.only(bottom: AppSpacing.lg),
                  child: CourseCardSkeleton(),
                ),
                CourseCardSkeleton(),
              ],
            )
          : GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: _gridDelegate(columns),
              itemCount: columns * 2,
              itemBuilder: (context, index) => const CourseCardSkeleton(),
            ),
    );
  }
}
