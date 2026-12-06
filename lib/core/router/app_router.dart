import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/auth/presentation/cubit/auth_state.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/courses/presentation/screens/courses_screen.dart';
import '../../features/my_courses/presentation/screens/my_courses_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/shell/presentation/main_shell.dart';
import '../localization/l10n_extension.dart';
import '../widgets/placeholder_screen.dart';
import 'app_routes.dart';
import 'auth_refresh_notifier.dart';

/// Creates the app router. It needs the [AuthCubit] to know who is logged in.
GoRouter createAppRouter(AuthCubit authCubit) {
  return GoRouter(
    initialLocation: AppRoutes.splash,

    // Re-check the redirect every time the auth state changes.
    refreshListenable: AuthRefreshNotifier(authCubit.stream),
    redirect: (context, state) {
      return _redirect(authCubit.state.status, state.matchedLocation);
    },

    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),

      // TEMPORARY placeholders, replaced by real screens in Phase 3C.
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) {
          return PlaceholderScreen(title: context.l10n.goToRegister);
        },
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (context, state) {
          return PlaceholderScreen(title: context.l10n.forgotPasswordLink);
        },
      ),

      // The three main tabs. Each branch keeps its own state.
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
}

/// Decides where the user must go. Returning null means "stay here".
String? _redirect(AuthStatus status, String location) {
  final bool isAuthPage = AppRoutes.authPages.contains(location);
  final bool isSplash = location == AppRoutes.splash;

  switch (status) {
    case AuthStatus.unknown:
      // Still checking the saved session: show the splash.
      return isSplash ? null : AppRoutes.splash;

    case AuthStatus.authenticated:
      // Logged in: login pages and splash are not needed anymore.
      return (isAuthPage || isSplash) ? AppRoutes.courses : null;

    case AuthStatus.unauthenticated:
      // Logged out: only login, register and forgot password are allowed.
      return isAuthPage ? null : AppRoutes.login;
  }
}
