import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/section_card.dart';
import '../../../../shared/labels.dart';
import '../../entity/today_routine.dart';

/// A routine of today in the board, with the buttons to start it or use
/// its minimum version.
class RoutineCard extends StatelessWidget {
  const RoutineCard({
    super.key,
    required this.item,
    required this.onOpen,
    required this.onMinimum,
  });

  final TodayRoutine item;
  final VoidCallback onOpen;
  final VoidCallback onMinimum;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final routine = item.routine;
    return SectionCard(
      onTap: onOpen,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Row(
            spacing: 8,
            children: [
              Tag(icon: Icons.flag, label: priorityLabels[routine.priority]!),
              if (routine.time != null)
                Tag(icon: Icons.schedule, label: routine.time!),
            ],
          ),
          Text(routine.name, style: theme.textTheme.titleMedium),
          if (routine.reason != null) Text('Motivo: ${routine.reason}'),
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: Text(
                  routine.minimumVersion == null
                      ? ''
                      : 'Versión mínima: ${routine.minimumVersion}',
                ),
              ),
              if (item.subtasks.isNotEmpty)
                Text('${item.completedSubtasks}/${item.subtasks.length}'),
            ],
          ),
          if (!item.status.isCompleted)
            Row(
              spacing: 8,
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: onOpen,
                    icon: const Icon(Icons.play_arrow),
                    label: const Text('Empezar'),
                  ),
                ),
                if (routine.minimumVersion != null)
                  OutlinedButton(
                    onPressed: onMinimum,
                    child: const Text('Mínima'),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
