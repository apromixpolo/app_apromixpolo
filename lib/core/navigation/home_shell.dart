import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/settings/controller/settings_providers.dart';
import '../theme/app_theme.dart';

/// Top bar and bottom navigation shared by the four main sections.
class HomeShell extends ConsumerWidget {
  const HomeShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          spacing: 10,
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: scheme.primaryContainer,
              child: Icon(Icons.wb_twilight, color: scheme.onPrimaryContainer),
            ),
            Flexible(
              child: Text(
                'apromixpolo',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
          ],
        ),
        actions: [
          IconButton.filledTonal(
            style: _circleStyle(scheme),
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            tooltip: 'Cambiar tema',
            onPressed: () => ref.read(setDarkThemeProvider)(!isDark),
          ),
          IconButton.filledTonal(
            style: _circleStyle(scheme),
            icon: const Icon(Icons.settings),
            tooltip: 'Ajustes',
            onPressed: () => context.push('/settings'),
          ),
          const SizedBox(width: AppSpacing.sm),
        ],
      ),
      body: shell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: (index) => shell.goBranch(
          index,
          initialLocation: index == shell.currentIndex,
        ),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.today), label: 'Hoy'),
          NavigationDestination(
            icon: Icon(Icons.center_focus_strong),
            label: 'Concentración',
          ),
          NavigationDestination(icon: Icon(Icons.insights), label: 'Progreso'),
          NavigationDestination(
            icon: Icon(Icons.hourglass_bottom),
            label: 'Uso',
          ),
        ],
      ),
    );
  }

  ButtonStyle _circleStyle(ColorScheme scheme) => IconButton.styleFrom(
        backgroundColor: scheme.surfaceContainerHigh,
        foregroundColor: scheme.onSurface,
        minimumSize: const Size.square(AppSpacing.touchTarget),
      );
}
