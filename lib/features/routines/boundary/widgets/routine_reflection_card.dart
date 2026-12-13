import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/section_card.dart';
import '../../../../shared/labels.dart';
import '../../controller/routine_providers.dart';
import '../../entity/today_routine.dart';

/// Optional emotion and short note about the routine.
class RoutineReflectionCard extends ConsumerWidget {
  const RoutineReflectionCard({super.key, required this.item});

  final TodayRoutine item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final actions = ref.read(routineActionsProvider);
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Text(
            '¿Cómo te sientes hoy con esta rutina?',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const Text('Opcional. Observa tu estado sin juzgarte.'),
          Wrap(
            spacing: 8,
            children: [
              for (final emotion in emotions)
                ChoiceChip(
                  label: Text(emotion),
                  selected: item.log.emotion == emotion,
                  onSelected: (selected) =>
                      actions.setEmotion(item, selected ? emotion : null),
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
            onChanged: (value) => actions.setNote(item, value),
          ),
        ],
      ),
    );
  }
}
