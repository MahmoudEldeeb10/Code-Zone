import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theme/theme_extensions.dart';
import '../../../../core/utils/tab_refresh_notifier.dart';
import '../../data/repositories/my_courses_repository.dart';
import '../cubit/my_courses_cubit.dart';
import '../widgets/my_courses_content.dart';

/// Gives the screen its own MyCoursesCubit and starts loading.
class MyCoursesScreen extends StatelessWidget {
  const MyCoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        return MyCoursesCubit(context.read<MyCoursesRepository>())
          ..loadSubscriptions();
      },
      child: const _MyCoursesView(),
    );
  }
}

class _MyCoursesView extends StatefulWidget {
  const _MyCoursesView();

  @override
  State<_MyCoursesView> createState() => _MyCoursesViewState();
}

class _MyCoursesViewState extends State<_MyCoursesView> {
  late final TabRefreshNotifier _tabs;

  @override
  void initState() {
    super.initState();
    // Reload the data every time the student opens this tab.
    _tabs = context.read<TabRefreshNotifier>();
    _tabs.addListener(_onTabChanged);
  }

  void _onTabChanged() {
    if (_tabs.selectedTab == TabRefreshNotifier.myCourses) {
      context.read<MyCoursesCubit>().loadSubscriptions();
    }
  }

  @override
  void dispose() {
    _tabs.removeListener(_onTabChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => context.read<MyCoursesCubit>().loadSubscriptions(),
          child: CustomScrollView(
            // Lets the pull-to-refresh work even when the list is short.
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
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
                      Text(
                        l10n.navMyCourses,
                        style: context.text.headlineLarge,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        l10n.myCoursesSubtitle,
                        style: context.bodySecondary,
                      ),
                    ],
                  ),
                ),
              ),
              const SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.screenPadding,
                  AppSpacing.xl,
                  AppSpacing.screenPadding,
                  AppSpacing.xxl,
                ),
                sliver: MyCoursesContent(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
