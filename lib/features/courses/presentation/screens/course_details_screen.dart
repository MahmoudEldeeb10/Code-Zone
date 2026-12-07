import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/error_messages.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/network/app_exception.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/utils/app_snackbar.dart';
import '../../../../core/widgets/message_view.dart';
import '../../data/models/course_details_model.dart';
import '../../data/models/lesson_model.dart';
import '../../data/repositories/course_repository.dart';
import '../cubit/course_details_cubit.dart';
import '../cubit/course_details_state.dart';
import '../widgets/course_details_skeleton.dart';
import '../widgets/course_info_section.dart';
import '../widgets/curriculum_section.dart';
import '../widgets/enroll_button.dart';
import '../widgets/enrollment_panels.dart';

/// Gives the screen its own CourseDetailsCubit and starts loading.
class CourseDetailsScreen extends StatelessWidget {
  const CourseDetailsScreen({super.key, required this.courseId});

  final String courseId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        return CourseDetailsCubit(context.read<CourseRepository>(), courseId)
          ..loadDetails();
      },
      child: const _CourseDetailsView(),
    );
  }
}

class _CourseDetailsView extends StatelessWidget {
  const _CourseDetailsView();

  /// Show a message only when the student just subscribed or the
  /// subscribe request failed.
  bool _shouldListen(CourseDetailsState previous, CourseDetailsState current) {
    final bool justSubscribed =
        previous.details?.isEnrolled == false &&
        current.details?.isEnrolled == true;
    final bool newError =
        current.subscribeError != null &&
        previous.subscribeError != current.subscribeError;

    return justSubscribed || newError;
  }

  void _onStateChanged(BuildContext context, CourseDetailsState state) {
    final l10n = context.l10n;
    final AppException? error = state.subscribeError;

    showAppSnackBar(
      context,
      error != null ? error.localized(l10n) : l10n.subscribeSuccess,
    );
  }

  void _onLessonTap(
    BuildContext context,
    CourseDetailsModel details,
    LessonModel lesson,
  ) {
    if (details.isLessonUnlocked(lesson)) {
      context.push(AppRoutes.learn(details.course.id, lessonId: lesson.id));
    } else {
      showAppSnackBar(context, context.l10n.lessonLockedMessage);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.courseDetailsTitle)),
      body: BlocConsumer<CourseDetailsCubit, CourseDetailsState>(
        listenWhen: _shouldListen,
        listener: _onStateChanged,
        builder: (context, state) {
          switch (state.status) {
            case CourseDetailsStatus.loading:
              return const CourseDetailsSkeleton();

            case CourseDetailsStatus.failure:
              return MessageView(
                icon: Icons.wifi_off_rounded,
                title: l10n.loadErrorTitle,
                message: state.error?.localized(l10n),
                actionLabel: l10n.retry,
                onAction: () =>
                    context.read<CourseDetailsCubit>().loadDetails(),
              );

            case CourseDetailsStatus.success:
              // LayoutBuilder gives the width we really have.
              return LayoutBuilder(
                builder: (context, constraints) {
                  final bool isWide = constraints.maxWidth >= 840;
                  return _buildContent(context, state, isWide);
                },
              );
          }
        },
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    CourseDetailsState state,
    bool isWide,
  ) {
    final CourseDetailsModel details = state.details!;
    final CourseDetailsCubit cubit = context.read<CourseDetailsCubit>();

    final Widget button = EnrollButton(
      details: details,
      isSubscribing: state.isSubscribing,
      onSubscribe: cubit.subscribe,
      // Opens the next lesson the student should watch.
      onContinue: () => context.push(AppRoutes.learn(details.course.id)),
    );

    final Widget mainContent = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CourseInfoSection(details: details),
        const SizedBox(height: AppSpacing.xxl),
        CurriculumSection(
          details: details,
          onLessonTap: (lesson) => _onLessonTap(context, details, lesson),
        ),
      ],
    );

    // Tablet / desktop: content on one side, subscribe card on the other.
    if (isWide) {
      return SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: mainContent),
            const SizedBox(width: AppSpacing.xxl),
            SizedBox(
              width: 320,
              child: SubscribeCard(details: details, button: button),
            ),
          ],
        ),
      );
    }

    // Phone: scrolling content with the subscribe bar fixed at the bottom.
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.screenPadding),
            child: mainContent,
          ),
        ),
        SubscribeBar(button: button),
      ],
    );
  }
}
