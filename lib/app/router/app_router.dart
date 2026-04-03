import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:gym_app/app/router/app_shell.dart';
import 'package:gym_app/features/auth/presentation/controllers/session_controller.dart';
import 'package:gym_app/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:gym_app/features/auth/presentation/pages/login_page.dart';
import 'package:gym_app/features/auth/presentation/pages/register_page.dart';
import 'package:gym_app/features/calculations/presentation/pages/calculations_page.dart';
import 'package:gym_app/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:gym_app/features/exercises/presentation/pages/exercise_details_page.dart';
import 'package:gym_app/features/exercises/presentation/pages/exercises_page.dart';
import 'package:gym_app/features/habits/presentation/pages/habits_page.dart';
import 'package:gym_app/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:gym_app/features/progress/presentation/pages/progress_page.dart';
import 'package:gym_app/features/settings/presentation/pages/settings_page.dart';
import 'package:gym_app/features/workout/presentation/pages/workout_execution_page.dart';
import 'package:gym_app/features/workout/presentation/pages/workout_plan_details_page.dart';
import 'package:gym_app/features/workout/presentation/pages/workouts_page.dart';
import 'package:gym_app/shared/widgets/app_loading_indicator.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _dashboardNavigatorKey = GlobalKey<NavigatorState>();
final _workoutsNavigatorKey = GlobalKey<NavigatorState>();
final _exercisesNavigatorKey = GlobalKey<NavigatorState>();
final _progressNavigatorKey = GlobalKey<NavigatorState>();
final _settingsNavigatorKey = GlobalKey<NavigatorState>();

final appRouterProvider = Provider<GoRouter>((ref) {
  final session = ref.watch(sessionControllerProvider);

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/splash',
    redirect: (context, state) {
      final location = state.matchedLocation;
      final isAuthRoute = {
        '/login',
        '/register',
        '/forgot-password',
      }.contains(location);

      if (session.isInitializing) {
        return location == '/splash' ? null : '/splash';
      }

      if (!session.isAuthenticated) {
        return isAuthRoute ? null : '/login';
      }

      if (session.needsOnboarding) {
        return location == '/onboarding' ? null : '/onboarding';
      }

      if (location == '/splash' || isAuthRoute || location == '/onboarding') {
        return '/dashboard';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const Scaffold(
          body: Center(
            child: AppLoadingIndicator(label: 'Preparando sua jornada'),
          ),
        ),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: '/forgot-password',
        builder: (context, state) => const ForgotPasswordPage(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            navigatorKey: _dashboardNavigatorKey,
            routes: [
              GoRoute(
                path: '/dashboard',
                builder: (context, state) => const DashboardPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _workoutsNavigatorKey,
            routes: [
              GoRoute(
                path: '/workouts',
                builder: (context, state) => const WorkoutsPage(),
                routes: [
                  GoRoute(
                    path: ':planId',
                    builder: (context, state) {
                      return WorkoutPlanDetailsPage(
                        planId: state.pathParameters['planId']!,
                      );
                    },
                  ),
                  GoRoute(
                    path: ':planId/:dayId/execute',
                    builder: (context, state) {
                      return WorkoutExecutionPage(
                        planId: state.pathParameters['planId']!,
                        dayId: state.pathParameters['dayId']!,
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _exercisesNavigatorKey,
            routes: [
              GoRoute(
                path: '/exercises',
                builder: (context, state) => const ExercisesPage(),
                routes: [
                  GoRoute(
                    path: ':exerciseId',
                    builder: (context, state) => ExerciseDetailsPage(
                      exerciseId: state.pathParameters['exerciseId']!,
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _progressNavigatorKey,
            routes: [
              GoRoute(
                path: '/progress',
                builder: (context, state) => const ProgressPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _settingsNavigatorKey,
            routes: [
              GoRoute(
                path: '/settings',
                builder: (context, state) => const SettingsPage(),
                routes: [
                  GoRoute(
                    path: 'habits',
                    builder: (context, state) => const HabitsPage(),
                  ),
                  GoRoute(
                    path: 'calculations',
                    builder: (context, state) => const CalculationsPage(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
