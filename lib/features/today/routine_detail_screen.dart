import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/widgets/section_card.dart';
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
    final theme = Theme.of(context);
    final routine = item.routine;
    final completed = item.status.isCompleted;
    final total = item.subtasks.length;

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
      // With subtasks, the routine completes when all of them are checked.
      bottomNavigationBar: !completed && total == 0
          ? SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: FilledButton.icon(
                  onPressed: () =>
                      repository.setStatus(item.log.id, RoutineStatus.done),
                  icon: const Icon(Icons.check_circle),
                  label: const Text('Completar rutina'),
                ),
              ),
            )
          : null,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
          children: [
            SectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      Tag(
                        icon: Icons.flag,
                        label: priorityLabels[routine.priority]!,
                      ),
                      if (routine.time != null)
                        Tag(icon: Icons.schedule, label: routine.time!),
                      Tag(
                        icon: Icons.timelapse,
                        label: switch (item.column) {
                          BoardColumn.todo => 'Por hacer',
                          BoardColumn.inProgress => 'En curso',
                          BoardColumn.done => 'Hecho',
                        },
                      ),
                    ],
                  ),
                  Text(routine.name, style: theme.textTheme.headlineSmall),
                  if (routine.reason != null) Text('Motivo: ${routine.reason}'),
                ],
              ),
            ),
            if (total > 0)
              SectionCard(
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Expanded(child: Text('Subtareas')),
                        Text('${item.completedSubtasks} / $total'),
                      ],
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: item.completedSubtasks / total,
                    ),
                    for (final state in item.subtasks)
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        controlAffinity: ListTileControlAffinity.leading,
                        title: Text(state.subtask.name),
                        value: state.completed,
                        onChanged: (value) => repository.setSubtask(
                          item,
                          state.subtask.id,
                          completed: value ?? false,
                        ),
                      ),
                  ],
                ),
              ),
            if (completed)
              SectionCard(
                child: Row(
                  spacing: 8,
                  children: [
                    const Icon(Icons.check_circle),
                    Expanded(
                      child: Text(
                        item.status == RoutineStatus.minimum
                            ? 'Cumplida con la versión mínima'
                            : 'Rutina cumplida',
                      ),
                    ),
                    TextButton(
                      onPressed: () => repository.setStatus(
                        item.log.id,
                        RoutineStatus.pending,
                      ),
                      child: const Text('Deshacer'),
                    ),
                  ],
                ),
              )
            else if (routine.minimumVersion != null)
              SectionCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 8,
                  children: [
                    Text(
                      '¿Día cansado? Usa la versión mínima',
                      style: theme.textTheme.titleMedium,
                    ),
                    Text(routine.minimumVersion!),
                    OutlinedButton.icon(
                      onPressed: () => repository.setStatus(
                        item.log.id,
                        RoutineStatus.minimum,
                      ),
                      icon: const Icon(Icons.bolt),
                      label: const Text('Completar versión mínima'),
                    ),
                  ],
                ),
              ),
            SectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 8,
                children: [
                  Text(
                    '¿Cómo te sientes hoy con esta rutina?',
                    style: theme.textTheme.titleMedium,
                  ),
                  const Text('Opcional. Observa tu estado sin juzgarte.'),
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
                  TextFormField(
                    key: ValueKey(item.log.id),
                    initialValue: item.log.note,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      hintText: 'Nota breve (opcional): ¿qué te ayudó '
                          'o qué te frenó hoy?',
                    ),
                    onChanged: (value) =>
                        repository.setNote(item.log.id, value),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
