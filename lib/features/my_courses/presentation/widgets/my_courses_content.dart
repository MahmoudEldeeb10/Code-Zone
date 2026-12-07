import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/error_messages.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/theme_extensions.dart';
import '../../../../core/widgets/message_view.dart';
import '../../data/models/subscription_model.dart';
import '../cubit/my_courses_cubit.dart';
import '../cubit/my_courses_state.dart';
import 'my_courses_skeleton.dart';
import 'stats_card.dart';
import 'subscription_card.dart';

/// The part of the screen under the title. It is a sliver, so it must be
/// placed inside a CustomScrollView.
class MyCoursesContent extends StatelessWidget {
  const MyCoursesContent({super.key});

  @override
  Widget build(BuildContext context) {
    // The number of columns depends on the width we really have.
    return SliverLayoutBuilder(
      builder: (context, constraints) {
        final int columns = constraints.crossAxisExtent >= 720 ? 2 : 1;

        return BlocBuilder<MyCoursesCubit, MyCoursesState>(
          builder: (context, state) => _buildContent(context, state, columns),
        );
      },
    );
  }

  Widget _buildContent(
    BuildContext context,
    MyCoursesState state,
    int columns,
  ) {
    final l10n = context.l10n;

    switch (state.status) {
      case MyCoursesStatus.loading:
        return SliverToBoxAdapter(child: MyCoursesSkeleton(columns: columns));

      case MyCoursesStatus.failure:
        return SliverFillRemaining(
          hasScrollBody: false,
          child: MessageView(
            icon: Icons.wifi_off_rounded,
            title: l10n.loadErrorTitle,
            message: state.error?.localized(l10n),
            actionLabel: l10n.retry,
            onAction: () => context.read<MyCoursesCubit>().loadSubscriptions(),
          ),
        );

      case MyCoursesStatus.success:
        if (state.subscriptions.isEmpty) {
          return SliverFillRemaining(
            hasScrollBody: false,
            child: MessageView(
              icon: Icons.card_membership_outlined,
              title: l10n.noSubscriptionsTitle,
              message: l10n.noSubscriptionsMessage,
              actionLabel: l10n.browseCourses,
              onAction: () => context.go(AppRoutes.courses),
            ),
          );
        }
        return _buildSubscriptions(context, state, columns);
    }
  }

  Widget _buildSubscriptions(
    BuildContext context,
    MyCoursesState state,
    int columns,
  ) {
    final l10n = context.l10n;
    final List<SubscriptionModel> subscriptions = state.subscriptions;

    Widget buildCard(BuildContext context, int index) {
      final SubscriptionModel subscription = subscriptions[index];
      final bool isActive = state.isActive(subscription);

      return SubscriptionCard(
        key: ValueKey(subscription.course.id),
        subscription: subscription,
        isActive: isActive,
        onPressed: () => _openCourse(context, subscription, isActive),
      );
    }

    // SliverMainAxisGroup puts several slivers one after the other.
    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              StatsCard(
                activeCount: state.activeCount,
                completedLessons: state.completedLessons,
                totalLessons: state.totalLessons,
              ),
              const SizedBox(height: AppSpacing.xxl),
              Text(l10n.yourCurrentCourses, style: context.text.titleLarge),
              const SizedBox(height: AppSpacing.md),
            ],
          ),
        ),

        if (columns == 1)
          SliverList.separated(
            itemCount: subscriptions.length,
            itemBuilder: buildCard,
            separatorBuilder: (context, index) {
              return const SizedBox(height: AppSpacing.lg);
            },
          )
        else
          SliverGrid.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: AppSpacing.lg,
              mainAxisSpacing: AppSpacing.lg,
              mainAxisExtent: 260, // Fixed card height inside the grid.
            ),
            itemCount: subscriptions.length,
            itemBuilder: buildCard,
          ),

        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(top: AppSpacing.xxl),
            child: Center(
              child: Text(
                l10n.myCoursesFooter,
                textAlign: TextAlign.center,
                style: context.text.bodySmall,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _openCourse(
    BuildContext context,
    SubscriptionModel subscription,
    bool isActive,
  ) async {
    final String courseId = subscription.course.id;

    // An ended subscription goes to the course page, where it can be renewed.
    if (!isActive) {
      context.go(AppRoutes.courseDetails(courseId));
      return;
    }

    // The lesson screen opens inside this tab, so "back" returns here.
    await context.push(AppRoutes.myCoursesLearn(courseId));

    // The student may have finished lessons: reload the progress.
    if (context.mounted) {
      context.read<MyCoursesCubit>().loadSubscriptions();
    }
  }
}
