import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../shared/labels.dart';
import '../../service/routine_rules.dart';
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
    final scheme = theme.colorScheme;
    final routine = item.routine;
    final muted = theme.textTheme.bodyLarge?.copyWith(
      color: scheme.onSurfaceVariant,
    );
    return SectionCard(
      onTap: onOpen,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Row(
            spacing: AppSpacing.sm,
            children: [
              Tag(icon: Icons.flag, label: priorityLabels[routine.priority]!),
              if (routine.time != null)
                Tag(
                  icon: Icons.schedule,
                  label: periodLabel(routine.time, routine.endTime)!,
                  mono: true,
                ),
            ],
          ),
          Text(routine.name, style: theme.textTheme.headlineMedium),
          if (routine.reason != null)
            Text('Motivo: ${routine.reason}', style: muted),
          if (routine.minimumVersion != null || item.subtasks.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: scheme.surfaceContainer,
                borderRadius: BorderRadius.circular(AppShapes.field),
              ),
              child: Row(
                spacing: AppSpacing.sm,
                children: [
                  Icon(Icons.bolt, size: 18, color: scheme.secondary),
                  Expanded(
                    child: Text(
                      routine.minimumVersion == null
                          ? 'Subtareas'
                          : 'Versión mínima: ${routine.minimumVersion}',
                      style: theme.textTheme.bodyMedium,
                    ),
                  ),
                  if (item.subtasks.isNotEmpty)
                    Text(
                      '${item.completedSubtasks}/${item.subtasks.length}',
                      style: AppNumbers.small,
                    ),
                ],
              ),
            ),
          if (!item.status.isCompleted)
            Row(
              spacing: AppSpacing.sm,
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
