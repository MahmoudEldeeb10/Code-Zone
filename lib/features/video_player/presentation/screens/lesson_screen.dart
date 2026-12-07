import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/error_messages.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/utils/app_snackbar.dart';
import '../../../../core/widgets/message_view.dart';
import '../../../courses/data/models/lesson_model.dart';
import '../../../courses/data/repositories/course_repository.dart';
import '../../data/repositories/progress_repository.dart';
import '../cubit/lesson_cubit.dart';
import '../cubit/lesson_state.dart';
import '../widgets/lesson_header.dart';
import '../widgets/lesson_screen_skeleton.dart';
import '../widgets/lesson_side_panel.dart';
import '../widgets/lesson_video_view.dart';
import '../widgets/locked_lesson_view.dart';

/// The lesson screen: the video, the lesson info and the lessons list.
/// If [lessonId] is null, it opens the next lesson the student should watch.
class LessonScreen extends StatelessWidget {
  const LessonScreen({super.key, required this.courseId, this.lessonId});

  final String courseId;
  final String? lessonId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        return LessonCubit(
          courseRepository: context.read<CourseRepository>(),
          progressRepository: context.read<ProgressRepository>(),
          courseId: courseId,
          lessonId: lessonId,
        )..load();
      },
      child: _LessonView(courseId: courseId),
    );
  }
}

class _LessonView extends StatelessWidget {
  const _LessonView({required this.courseId});

  final String courseId;

  void _onLessonTap(
    BuildContext context,
    LessonState state,
    LessonModel lesson,
  ) {
    if (state.details!.isLessonUnlocked(lesson)) {
      context.read<LessonCubit>().selectLesson(lesson.id);
    } else {
      showAppSnackBar(context, context.l10n.lessonLockedMessage);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        title: BlocSelector<LessonCubit, LessonState, String?>(
          selector: (state) => state.details?.course.title,
          builder: (context, title) => Text(title ?? ''),
        ),
      ),
      body: BlocBuilder<LessonCubit, LessonState>(
        builder: (context, state) {
          switch (state.status) {
            case LessonStatus.loading:
              return const LessonScreenSkeleton();

            case LessonStatus.failure:
              return MessageView(
                icon: Icons.wifi_off_rounded,
                title: l10n.loadErrorTitle,
                message: state.error?.localized(l10n),
                actionLabel: l10n.retry,
                onAction: () => context.read<LessonCubit>().load(),
              );

            case LessonStatus.success:
              if (state.currentLesson == null) {
                return MessageView(
                  icon: Icons.video_library_outlined,
                  title: l10n.noLessonsYet,
                );
              }
              return LayoutBuilder(
                builder: (context, constraints) {
                  return _buildContent(context, state, constraints);
                },
              );
          }
        },
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    LessonState state,
    BoxConstraints constraints,
  ) {
    final LessonCubit cubit = context.read<LessonCubit>();
    final LessonModel lesson = state.currentLesson!;

    // A locked lesson shows a message instead of the player.
    // The key makes a new player for every lesson.
    final Widget video = AspectRatio(
      aspectRatio: 16 / 9,
      child: state.isCurrentLocked
          ? LockedLessonView(courseId: courseId)
          : LessonVideoView(
              key: ValueKey(lesson.id),
              lesson: lesson,
              startAt: state.startPosition,
              onPositionChanged: (position) {
                cubit.savePosition(lesson.id, position);
              },
              onCompleted: () => cubit.markCompleted(lesson.id),
            ),
    );

    final Widget header = LessonHeader(
      number: state.currentNumber,
      total: state.lessons.length,
      lesson: lesson,
    );

    final Widget panel = LessonSidePanel(
      state: state,
      onLessonTap: (tapped) => _onLessonTap(context, state, tapped),
    );

    // ---------- Tablet / desktop: video on one side, lessons on the other.
    if (constraints.maxWidth >= 900) {
      return Padding(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppRadius.medium),
                      child: video,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    header,
                  ],
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.xxl),
            SizedBox(width: 360, child: SingleChildScrollView(child: panel)),
          ],
        ),
      );
    }

    final Widget details = Padding(
      padding: const EdgeInsets.all(AppSpacing.screenPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          header,
          const SizedBox(height: AppSpacing.xl),
          panel,
        ],
      ),
    );

    // ---------- Phone: the video stays at the top while the rest scrolls.
    // If the video would cover too much of the screen (landscape), the
    // video scrolls together with the rest.
    final double videoHeight = constraints.maxWidth * 9 / 16;
    final bool pinVideo = videoHeight <= constraints.maxHeight * 0.5;

    if (pinVideo) {
      return Column(
        children: [
          video,
          Expanded(child: SingleChildScrollView(child: details)),
        ],
      );
    }

    return SingleChildScrollView(child: Column(children: [video, details]));
  }
}
