import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/challenges/boundary/pages/recovery_page.dart';
import '../../features/challenges/boundary/pages/removal_page.dart';
import '../../features/focus/boundary/pages/focus_page.dart';
import '../../features/onboarding/boundary/pages/onboarding_page.dart';
import '../../features/progress/boundary/pages/progress_page.dart';
import '../../features/routines/boundary/pages/routine_detail_page.dart';
import '../../features/routines/boundary/pages/routine_form_page.dart';
import '../../features/routines/boundary/pages/routine_list_page.dart';
import '../../features/routines/boundary/pages/today_page.dart';
import '../../features/settings/boundary/pages/settings_page.dart';
import '../../features/usage/boundary/pages/usage_page.dart';
import 'home_shell.dart';

/// [onboarded] is null while it is being read, false before the welcome flow
/// is done and true afterwards. The router redirects when it changes.
GoRouter createRouter(ValueListenable<bool?> onboarded) {
  StatefulShellBranch branch(String path, GoRouterWidgetBuilder builder) =>
      StatefulShellBranch(routes: [GoRoute(path: path, builder: builder)]);

  return GoRouter(
    initialLocation: '/today',
    refreshListenable: onboarded,
    redirect: (context, state) {
      final done = onboarded.value;
      final location = state.matchedLocation;
      if (done == null) return location == '/loading' ? null : '/loading';
      if (!done) return location == '/welcome' ? null : '/welcome';
      if (location == '/welcome' || location == '/loading') return '/today';
      return null;
    },
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => HomeShell(shell: shell),
        branches: [
          branch('/today', (context, state) => const TodayPage()),
          branch(
            '/focus',
            (context, state) => FocusPage(
              routineId: int.tryParse(state.uri.queryParameters['routine'] ?? ''),
            ),
          ),
          branch('/progress', (context, state) => const ProgressPage()),
          branch('/usage', (context, state) => const UsagePage()),
        ],
      ),
      GoRoute(
        path: '/today/:id',
        builder: (context, state) => RoutineDetailPage(
          routineId: int.parse(state.pathParameters['id']!),
        ),
      ),
      GoRoute(
        path: '/routines',
        builder: (context, state) => const RoutineListPage(),
      ),
      GoRoute(
        path: '/routines/new',
        builder: (context, state) => const RoutineFormPage(),
      ),
      GoRoute(
        path: '/routines/:id/edit',
        builder: (context, state) => RoutineFormPage(
          routineId: int.parse(state.pathParameters['id']!),
        ),
      ),
      GoRoute(
        path: '/loading',
        builder: (context, state) => const Scaffold(),
      ),
      GoRoute(
        path: '/welcome',
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: '/blacklist-removal/:appId',
        builder: (context, state) => RemovalPage(
          appId: int.parse(state.pathParameters['appId']!),
        ),
      ),
      GoRoute(
        path: '/recovery',
        builder: (context, state) => const RecoveryPage(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsPage(),
      ),
    ],
  );
}
