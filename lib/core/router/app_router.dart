import 'package:go_router/go_router.dart';

import '../../features/courses/presentation/screens/courses_screen.dart';
import '../../features/my_courses/presentation/screens/my_courses_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/shell/presentation/main_shell.dart';
import 'app_routes.dart';

/// The app router. Each branch is one tab and keeps its own state.
final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.courses,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return MainShell(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.courses,
              builder: (context, state) => const CoursesScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.myCourses,
              builder: (context, state) => const MyCoursesScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.account,
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);
