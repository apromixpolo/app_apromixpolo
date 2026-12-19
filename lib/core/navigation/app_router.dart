import 'package:go_router/go_router.dart';

import '../../features/focus/boundary/pages/focus_page.dart';
import '../../features/progress/boundary/pages/progress_page.dart';
import '../../features/routines/boundary/pages/routine_detail_page.dart';
import '../../features/routines/boundary/pages/routine_form_page.dart';
import '../../features/routines/boundary/pages/routine_list_page.dart';
import '../../features/routines/boundary/pages/today_page.dart';
import '../../features/settings/boundary/pages/settings_page.dart';
import '../../features/usage/boundary/pages/usage_page.dart';
import 'home_shell.dart';

GoRouter createRouter() {
  StatefulShellBranch branch(String path, GoRouterWidgetBuilder builder) =>
      StatefulShellBranch(routes: [GoRoute(path: path, builder: builder)]);

  return GoRouter(
    initialLocation: '/today',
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
        path: '/settings',
        builder: (context, state) => const SettingsPage(),
      ),
    ],
  );
}
