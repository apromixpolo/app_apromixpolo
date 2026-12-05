import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/providers/routine_providers.dart';
import '../../domain/routine_rules.dart';
import '../routines/routine_labels.dart';

class RoutineDetailScreen extends ConsumerWidget {
  const RoutineDetailScreen({super.key, required this.routineId});

  final int routineId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final item = ref
        .watch(todayRoutinesProvider)
        .value
        ?.where((i) => i.routine.id == routineId)
        .firstOrNull;
    if (item == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Esta rutina no está programada hoy.')),
      );
    }

    final repository = ref.read(routineRepositoryProvider);
    final routine = item.routine;
    final completed = item.status.isCompleted;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle de rutina'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            tooltip: 'Editar',
            onPressed: () => context.push('/routines/$routineId/edit'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(routine.name, style: Theme.of(context).textTheme.headlineSmall),
          if (routine.reason != null) Text('Motivo: ${routine.reason}'),
          const SizedBox(height: 16),
          for (final state in item.subtasks)
            CheckboxListTile(
              controlAffinity: ListTileControlAffinity.leading,
              title: Text(state.subtask.name),
              value: state.completed,
              onChanged: (value) => repository.setSubtask(
                item,
                state.subtask.id,
                completed: value ?? false,
              ),
            ),
          if (completed)
            ListTile(
              leading: const Icon(Icons.check_circle),
              title: Text(
                item.status == RoutineStatus.minimum
                    ? 'Cumplida con la versión mínima'
                    : 'Rutina cumplida',
              ),
              trailing: TextButton(
                onPressed: () =>
                    repository.setStatus(item.log.id, RoutineStatus.pending),
                child: const Text('Deshacer'),
              ),
            )
          else ...[
            if (routine.minimumVersion != null)
              OutlinedButton(
                onPressed: () =>
                    repository.setStatus(item.log.id, RoutineStatus.minimum),
                child: Text('Versión mínima: ${routine.minimumVersion}'),
              ),
            // With subtasks, the routine completes when all are checked.
            if (item.subtasks.isEmpty)
              FilledButton(
                onPressed: () =>
                    repository.setStatus(item.log.id, RoutineStatus.done),
                child: const Text('Completar rutina'),
              ),
          ],
          const SizedBox(height: 24),
          const Text('¿Cómo te sientes? (opcional)'),
          Wrap(
            spacing: 8,
            children: [
              for (final emotion in emotions)
                ChoiceChip(
                  label: Text(emotion),
                  selected: item.log.emotion == emotion,
                  onSelected: (selected) => repository.setEmotion(
                    item.log.id,
                    selected ? emotion : null,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
