import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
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
    final theme = Theme.of(context);
    return SectionCard(
      color: theme.colorScheme.primaryContainer,
      child: Row(
        spacing: AppSpacing.md,
        children: [
          Icon(Icons.check_circle, color: theme.colorScheme.onPrimaryContainer),
          Expanded(
            child: Text(
              item.status == RoutineStatus.minimum
                  ? 'Cumplida con la versión mínima'
                  : 'Rutina cumplida',
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.colorScheme.onPrimaryContainer,
              ),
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
