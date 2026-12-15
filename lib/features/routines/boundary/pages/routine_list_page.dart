import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../controller/routine_providers.dart';
import '../widgets/routine_list_tile.dart';

/// All active routines, to open them for editing.
class RoutineListPage extends ConsumerWidget {
  const RoutineListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final routines = ref.watch(activeRoutinesProvider).value ?? [];
    return Scaffold(
      appBar: AppBar(title: const Text('Mis rutinas')),
      body: routines.isEmpty
          ? const Center(child: Text('Aún no tienes rutinas.'))
          : ListView(
              children: [
                for (final routine in routines)
                  RoutineListTile(routine: routine),
              ],
            ),
    );
  }
}
