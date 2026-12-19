import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../controller/routine_providers.dart';
import '../../entity/today_routine.dart';

/// Checklist of subtasks with their progress.
class RoutineSubtasksCard extends ConsumerWidget {
  const RoutineSubtasksCard({super.key, required this.item});

  final TodayRoutine item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final total = item.subtasks.length;
    final actions = ref.read(routineActionsProvider);
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.sm,
        children: [
          Row(
            children: [
              Expanded(
                child: Text('Subtareas', style: theme.textTheme.titleLarge),
              ),
              Text(
                '${item.completedSubtasks} / $total',
                style: AppNumbers.small.copyWith(color: scheme.primary),
              ),
            ],
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              minHeight: 6,
              value: item.completedSubtasks / total,
              backgroundColor: scheme.surfaceContainerHighest,
            ),
          ),
          for (final (index, state) in item.subtasks.indexed) ...[
            if (index > 0) const Divider(),
            InkWell(
              borderRadius: BorderRadius.circular(AppShapes.sm),
              onTap: () => actions.setSubtask(
                item,
                state.subtask.id,
                completed: !state.completed,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
                child: Row(
                  spacing: AppSpacing.md,
                  children: [
                    Checkbox(
                      value: state.completed,
                      onChanged: (value) => actions.setSubtask(
                        item,
                        state.subtask.id,
                        completed: value ?? false,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        state.subtask.name,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          decoration: state.completed
                              ? TextDecoration.lineThrough
                              : null,
                          color: state.completed
                              ? scheme.onSurfaceVariant
                              : null,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
