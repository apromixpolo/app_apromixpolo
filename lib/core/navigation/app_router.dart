import 'package:go_router/go_router.dart';

import '../../features/focus/focus_screen.dart';
import '../../features/progress/progress_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/today/today_screen.dart';
import '../../features/usage/usage_screen.dart';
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
          branch('/focus', (context, state) => const FocusScreen()),
          branch('/progress', (context, state) => const ProgressScreen()),
          branch('/usage', (context, state) => const UsageScreen()),
        ],
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
}
