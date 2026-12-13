import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/section_card.dart';
import '../../../../shared/routine_status.dart';
import '../../controller/routine_providers.dart';
import '../../entity/today_routine.dart';

/// Shown when the routine is completed, with the option to undo it.
class RoutineDoneCard extends ConsumerWidget {
  const RoutineDoneCard({super.key, required this.item});

  final TodayRoutine item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SectionCard(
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
            onPressed: () => ref.read(routineActionsProvider).undo(item),
            child: const Text('Deshacer'),
          ),
        ],
      ),
    );
  }
}
