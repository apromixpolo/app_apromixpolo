import 'package:go_router/go_router.dart';

import '../../features/focus/boundary/pages/focus_page.dart';
import '../../features/progress/boundary/pages/progress_page.dart';
import '../../features/routines/routine_form_screen.dart';
import '../../features/routines/routine_list_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/today/routine_detail_screen.dart';
import '../../features/today/today_screen.dart';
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
          branch('/today', (context, state) => const TodayScreen()),
          branch('/focus', (context, state) => const FocusPage()),
          branch('/progress', (context, state) => const ProgressPage()),
          branch('/usage', (context, state) => const UsagePage()),
        ],
      ),
      GoRoute(
        path: '/today/:id',
        builder: (context, state) => RoutineDetailScreen(
          routineId: int.parse(state.pathParameters['id']!),
        ),
      ),
      GoRoute(
        path: '/routines',
        builder: (context, state) => const RoutineListScreen(),
      ),
      GoRoute(
        path: '/routines/new',
        builder: (context, state) => const RoutineFormScreen(),
      ),
      GoRoute(
        path: '/routines/:id/edit',
        builder: (context, state) => RoutineFormScreen(
          routineId: int.parse(state.pathParameters['id']!),
        ),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
}
