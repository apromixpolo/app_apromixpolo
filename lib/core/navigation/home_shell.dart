import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Top bar and bottom navigation shared by the four main sections.
class HomeShell extends StatelessWidget {
  const HomeShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  static const _titles = ['Hoy', 'Concentración', 'Progreso', 'Uso'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[shell.currentIndex]),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: 'Ajustes',
            onPressed: () => context.push('/settings'),
          ),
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
}
