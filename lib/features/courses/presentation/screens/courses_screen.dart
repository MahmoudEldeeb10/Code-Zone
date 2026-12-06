import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theme/theme_extensions.dart';
import '../../data/repositories/course_repository.dart';
import '../cubit/courses_cubit.dart';
import '../widgets/category_filter_bar.dart';
import '../widgets/courses_header.dart';
import '../widgets/courses_list.dart';
import '../widgets/courses_search_field.dart';

/// Gives the screen its own CoursesCubit and starts loading the courses.
class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        return CoursesCubit(context.read<CourseRepository>())..loadCourses();
      },
      child: const _CoursesView(),
    );
  }
}

class _CoursesView extends StatelessWidget {
  const _CoursesView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => context.read<CoursesCubit>().loadCourses(),
          child: CustomScrollView(
            // Lets the pull-to-refresh work even when the list is short.
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              // Header, search, categories and the section title.
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenPadding,
                  AppSpacing.lg,
                  AppSpacing.screenPadding,
                  0,
                ),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const CoursesHeader(),
                      const SizedBox(height: AppSpacing.xl),
                      const CoursesSearchField(),
                      const SizedBox(height: AppSpacing.lg),
                      const CategoryFilterBar(),
                      const SizedBox(height: AppSpacing.xxl),
                      Text(
                        l10n.featuredCourses,
                        style: context.text.titleLarge,
                      ),
                    ],
                  ),
                ),
              ),

              // The courses (skeleton, error, empty, list or grid).
              const SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.screenPadding,
                  AppSpacing.md,
                  AppSpacing.screenPadding,
                  AppSpacing.xxl,
                ),
                sliver: CoursesList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
