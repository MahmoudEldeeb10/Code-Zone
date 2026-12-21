import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/auth/presentation/cubit/auth_state.dart';
import '../../features/auth/presentation/screens/forgot_password_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/courses/presentation/screens/course_details_screen.dart';
import '../../features/courses/presentation/screens/courses_screen.dart';
import '../../features/my_courses/presentation/screens/my_courses_screen.dart';
import '../../features/profile/presentation/screens/change_password_screen.dart';
import '../../features/profile/presentation/screens/edit_profile_screen.dart';
import '../../features/profile/presentation/screens/help_support_screen.dart';
import '../../features/profile/presentation/screens/privacy_policy_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/shell/presentation/main_shell.dart';
import '../../features/video_player/presentation/screens/lesson_screen.dart';
import 'app_routes.dart';
import 'auth_refresh_notifier.dart';
import '../../features/shell/presentation/animated_branch_container.dart';
import '../../features/admin/presentation/screens/admin_courses_screen.dart';

/// Creates the app router. It needs the [AuthCubit] to know who is logged in.
GoRouter createAppRouter(AuthCubit authCubit) {
  return GoRouter(
    initialLocation: AppRoutes.splash,

    // Re-check the redirect every time the auth state changes.
    refreshListenable: AuthRefreshNotifier(authCubit.stream),
    redirect: (context, state) {
      return _redirect(authCubit.state.status, state.matchedLocation);
    },

    // An address we do not know (for example a mistyped one) goes through
    // the splash, and the redirect above sends the user to the right page.
    onException: (context, state, router) => router.go(AppRoutes.splash),

    routes: [
      // The empty address "/" goes to the splash.
      GoRoute(
        path: AppRoutes.root,
        redirect: (context, state) => AppRoutes.splash,
      ),
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),

      // The three main tabs. Each branch keeps its own state.
      StatefulShellRoute(
        navigatorContainerBuilder: (context, navigationShell, children) {
          return AnimatedBranchContainer(
            currentIndex: navigationShell.currentIndex,
            children: children,
          );
        },
        builder: (context, state, navigationShell) {
          return MainShell(navigationShell: navigationShell);
        },
        branches: [
          // ---------- Tab 1: Courses ----------
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.courses,
                builder: (context, state) => const CoursesScreen(),
                routes: [
                  // /courses/:courseId  (the bottom bar stays visible)
                  GoRoute(
                    path: ':${AppRoutes.courseIdParam}',
                    builder: (context, state) {
                      return CourseDetailsScreen(
                        courseId:
                            state.pathParameters[AppRoutes.courseIdParam]!,
                      );
                    },
                    routes: [
                      // /courses/:courseId/learn
                      // Continue where the student stopped.
                      GoRoute(
                        path: AppRoutes.learnSegment,
                        builder: (context, state) {
                          return LessonScreen(
                            courseId:
                                state.pathParameters[AppRoutes.courseIdParam]!,
                          );
                        },
                      ),
                      // /courses/:courseId/learn/:lessonId
                      GoRoute(
                        path:
                            '${AppRoutes.learnSegment}/:${AppRoutes.lessonIdParam}',
                        builder: (context, state) {
                          return LessonScreen(
                            courseId:
                                state.pathParameters[AppRoutes.courseIdParam]!,
                            lessonId:
                                state.pathParameters[AppRoutes.lessonIdParam],
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),

          // ---------- Tab 2: My courses ----------
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.myCourses,
                builder: (context, state) => const MyCoursesScreen(),
                routes: [
                  // /my-courses/:courseId/learn
                  GoRoute(
                    path:
                        ':${AppRoutes.courseIdParam}/${AppRoutes.learnSegment}',
                    builder: (context, state) {
                      return LessonScreen(
                        courseId:
                            state.pathParameters[AppRoutes.courseIdParam]!,
                      );
                    },
                  ),
                  // /my-courses/:courseId/learn/:lessonId
                  GoRoute(
                    path:
                        ':${AppRoutes.courseIdParam}/${AppRoutes.learnSegment}/:${AppRoutes.lessonIdParam}',
                    builder: (context, state) {
                      return LessonScreen(
                        courseId:
                            state.pathParameters[AppRoutes.courseIdParam]!,
                        lessonId: state.pathParameters[AppRoutes.lessonIdParam],
                      );
                    },
                  ),
                ],
              ),
            ],
          ),

          // ---------- Tab 3: Account ----------
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.account,
                builder: (context, state) => const ProfileScreen(),
                routes: [
                  GoRoute(
                    path: AppRoutes.editProfileSegment,
                    builder: (context, state) => const EditProfileScreen(),
                  ),
                  GoRoute(
                    path: AppRoutes.changePasswordSegment,
                    builder: (context, state) => const ChangePasswordScreen(),
                  ),
                  GoRoute(
                    path: AppRoutes.helpSupportSegment,
                    builder: (context, state) => const HelpSupportScreen(),
                  ),
                  GoRoute(
                    path: AppRoutes.privacyPolicySegment,
                    builder: (context, state) => const PrivacyPolicyScreen(),
                  ),
                  GoRoute(
                    path: AppRoutes.adminSegment,
                    builder: (context, state) => const AdminCoursesScreen(),
                  ),
                ],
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
