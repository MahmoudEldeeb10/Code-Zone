import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'core/localization/l10n_extension.dart';
import 'core/localization/locale_cubit.dart';
import 'core/network/api_client.dart';
import 'core/router/app_router.dart';
import 'core/storage/local_storage.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_cubit.dart';
import 'core/utils/tab_refresh_notifier.dart';
import 'features/admin/data/repositories/admin_repository.dart';
import 'features/admin/data/repositories/firestore_admin_repository.dart';
import 'features/admin/presentation/cubit/admin_access_cubit.dart';
import 'features/auth/data/repositories/auth_repository.dart';
import 'features/auth/data/repositories/firebase_auth_repository.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';
import 'features/courses/data/repositories/course_repository.dart';
import 'features/courses/data/repositories/firestore_course_repository.dart';
import 'features/my_courses/data/repositories/firestore_my_courses_repository.dart';
import 'features/my_courses/data/repositories/my_courses_repository.dart';
import 'features/profile/data/repositories/firebase_profile_repository.dart';
import 'features/profile/data/repositories/profile_repository.dart';
import 'features/profile/presentation/cubit/settings_cubit.dart';
import 'features/video_player/data/repositories/firestore_progress_repository.dart';
import 'features/video_player/data/repositories/local_progress_repository.dart';
import 'features/video_player/data/repositories/progress_repository.dart';
import 'l10n/app_localizations.dart';

/// Root of the app: provides the shared objects every screen can use.
class CodeZoneApp extends StatelessWidget {
  const CodeZoneApp({super.key, required this.storage});

  final LocalStorage storage;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<LocalStorage>.value(value: storage),
        RepositoryProvider<ApiClient>(create: (_) => ApiClient(storage)),

        // Tells the tabs which tab was opened (to reload their data).
        RepositoryProvider<TabRefreshNotifier>(
          create: (_) => TabRefreshNotifier(),
        ),

        // THE SWAP POINT: each line decides which repository the screens use.
        // Finished lessons are in Firestore; the video position stays on the
        // device (see FirestoreProgressRepository).
        RepositoryProvider<AuthRepository>(
          create: (_) => FirebaseAuthRepository(),
        ),
        RepositoryProvider<CourseRepository>(
          create: (_) => FirestoreCourseRepository(),
        ),
        RepositoryProvider<ProgressRepository>(
          create: (_) => FirestoreProgressRepository(
            localRepository: LocalProgressRepository(storage),
          ),
        ),
        RepositoryProvider<MyCoursesRepository>(
          create: (context) {
            return FirestoreMyCoursesRepository(
              progressRepository: context.read<ProgressRepository>(),
            );
          },
        ),
        RepositoryProvider<ProfileRepository>(
          create: (_) => FirebaseProfileRepository(),
        ),
        RepositoryProvider<AdminRepository>(
          create: (_) => FirestoreAdminRepository(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => ThemeCubit(storage)),
          BlocProvider(create: (_) => LocaleCubit(storage)),
          BlocProvider(create: (_) => SettingsCubit(storage)),
          BlocProvider(
            // lazy: false = create it now, so the session check starts at
            // app launch (not when a screen asks for it).
            lazy: false,
            create: (context) {
              return AuthCubit(context.read<AuthRepository>())..checkSession();
            },
          ),
          // Knows if the logged-in account is a teacher. It must come AFTER
          // the AuthCubit, because it listens to it.
          BlocProvider(
            lazy: false,
            create: (context) {
              return AdminAccessCubit(
                repository: context.read<AdminRepository>(),
                authCubit: context.read<AuthCubit>(),
              );
            },
          ),
        ],
        child: const _AppView(),
      ),
    );
  }
}

/// Builds the MaterialApp using the current theme mode and language.
class _AppView extends StatefulWidget {
  const _AppView();

  @override
  State<_AppView> createState() => _AppViewState();
}

class _AppViewState extends State<_AppView> {
  // The router must be created once, not on every rebuild.
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = createAppRouter(context.read<AuthCubit>());
  }

  @override
  Widget build(BuildContext context) {
    final ThemeMode themeMode = context.watch<ThemeCubit>().state;
    final Locale locale = context.watch<LocaleCubit>().state;

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => context.l10n.appName,
      theme: AppTheme.light(locale.languageCode),
      darkTheme: AppTheme.dark(locale.languageCode),
      themeMode: themeMode,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      routerConfig: _router,
    );
  }
}
