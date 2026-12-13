import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/providers/routine_providers.dart';
import '../../shared/labels.dart';

class RoutineListScreen extends ConsumerWidget {
  const RoutineListScreen({super.key});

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
                  ListTile(
                    title: Text(routine.name),
                    subtitle: Text(
                      routine.weekdays
                          .split(',')
                          .map((d) => weekdayLabels[int.parse(d)])
                          .join(' '),
                    ),
                    trailing: const Icon(Icons.edit),
                    onTap: () =>
                        context.push('/routines/${routine.id}/edit'),
                  ),
              ],
            ),
    );
  }
}
