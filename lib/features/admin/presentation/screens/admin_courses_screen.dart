import 'package:code_zone/features/admin/presentation/widget/admin_course_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/error_messages.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/utils/app_snackbar.dart';
import '../../../../core/widgets/message_view.dart';
import '../../../../core/widgets/skeleton.dart';
import '../../data/models/admin_course_model.dart';
import '../../data/repositories/admin_repository.dart';
import '../cubit/admin_access_cubit.dart';
import '../cubit/admin_courses_cubit.dart';
import '../cubit/admin_courses_state.dart';

/// The teacher panel: all the courses.
/// A student who opens this address only sees a "no access" message.
class AdminCoursesScreen extends StatelessWidget {
  const AdminCoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final AdminAccess access = context.watch<AdminAccessCubit>().state;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.adminPanelTitle)),
      body: switch (access) {
        AdminAccess.unknown => const Center(child: CircularProgressIndicator()),
        AdminAccess.notAdmin => MessageView(
          icon: Icons.lock_outline_rounded,
          title: l10n.adminNoAccessTitle,
          message: l10n.adminNoAccessMessage,
        ),
        AdminAccess.admin => BlocProvider(
          create: (context) {
            return AdminCoursesCubit(context.read<AdminRepository>())
              ..loadCourses();
          },
          child: const _AdminCoursesBody(),
        ),
      },
    );
  }
}

class _AdminCoursesBody extends StatelessWidget {
  const _AdminCoursesBody();

  Future<void> _setPublished(
    BuildContext context,
    AdminCourseModel item,
    bool value,
  ) async {
    final l10n = context.l10n;
    final bool saved = await context.read<AdminCoursesCubit>().setPublished(
      item,
      value,
    );

    if (!saved && context.mounted) {
      showAppSnackBar(context, l10n.adminSaveFailed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocBuilder<AdminCoursesCubit, AdminCoursesState>(
      builder: (context, state) {
        switch (state.status) {
          case AdminCoursesStatus.loading:
            return const _AdminCoursesSkeleton();

          case AdminCoursesStatus.failure:
            return MessageView(
              icon: Icons.wifi_off_rounded,
              title: l10n.loadErrorTitle,
              message: state.error?.localized(l10n),
              actionLabel: l10n.retry,
              onAction: () => context.read<AdminCoursesCubit>().loadCourses(),
            );

          case AdminCoursesStatus.success:
            if (state.items.isEmpty) {
              return MessageView(
                icon: Icons.menu_book_outlined,
                title: l10n.adminNoCoursesTitle,
                message: l10n.adminNoCoursesMessage,
              );
            }

            return RefreshIndicator(
              onRefresh: () => context.read<AdminCoursesCubit>().loadCourses(),
              child: Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 800),
                  child: ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(AppSpacing.screenPadding),
                    itemCount: state.items.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: AppSpacing.md),
                    itemBuilder: (context, index) {
                      final AdminCourseModel item = state.items[index];

                      return AdminCourseTile(
                        key: ValueKey(item.course.id),
                        item: item,
                        onPublishedChanged: (value) =>
                            _setPublished(context, item, value),
                      );
                    },
                  ),
                ),
              ),
            );
        }
      },
    );
  }
}

/// Grey placeholders shown while the courses load.
class _AdminCoursesSkeleton extends StatelessWidget {
  const _AdminCoursesSkeleton();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 800),
        child: SkeletonPulse(
          child: ListView(
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.all(AppSpacing.screenPadding),
            children: [
              for (int i = 0; i < 5; i++) ...[
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(AppSpacing.lg),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SkeletonBox(width: 200, height: 18),
                              SizedBox(height: AppSpacing.sm),
                              SkeletonBox(width: 140, height: 12),
                            ],
                          ),
                        ),
                        SkeletonBox(width: 48, height: 28, radius: 14),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
