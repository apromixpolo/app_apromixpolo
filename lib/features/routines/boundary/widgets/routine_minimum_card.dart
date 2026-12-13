import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/section_card.dart';
import '../../controller/routine_providers.dart';
import '../../entity/today_routine.dart';

/// Offers the minimum version for a tired day.
class RoutineMinimumCard extends ConsumerWidget {
  const RoutineMinimumCard({super.key, required this.item});

  final TodayRoutine item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Text(
            '¿Día cansado? Usa la versión mínima',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          Text(item.routine.minimumVersion!),
          OutlinedButton.icon(
            onPressed: () =>
                ref.read(routineActionsProvider).completeMinimum(item),
            icon: const Icon(Icons.bolt),
            label: const Text('Completar versión mínima'),
          ),
        ],
      ),
    );
  }
}
