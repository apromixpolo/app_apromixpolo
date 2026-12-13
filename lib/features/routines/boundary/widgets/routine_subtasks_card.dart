import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/section_card.dart';
import '../../controller/routine_providers.dart';
import '../../entity/today_routine.dart';

/// Checklist of subtasks with their progress.
class RoutineSubtasksCard extends ConsumerWidget {
  const RoutineSubtasksCard({super.key, required this.item});

  final TodayRoutine item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final total = item.subtasks.length;
    final actions = ref.read(routineActionsProvider);
    return SectionCard(
      child: Column(
        children: [
          Row(
            children: [
              const Expanded(child: Text('Subtareas')),
              Text('${item.completedSubtasks} / $total'),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(value: item.completedSubtasks / total),
          for (final state in item.subtasks)
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              title: Text(state.subtask.name),
              value: state.completed,
              onChanged: (value) => actions.setSubtask(
                item,
                state.subtask.id,
                completed: value ?? false,
              ),
            ),
        ],
      ),
    );
  }
}
