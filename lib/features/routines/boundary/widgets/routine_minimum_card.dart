import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../controller/routine_providers.dart';
import '../../entity/today_routine.dart';

/// Offers the minimum version for a tired day.
class RoutineMinimumCard extends ConsumerWidget {
  const RoutineMinimumCard({super.key, required this.item});

  final TodayRoutine item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Row(
            spacing: AppSpacing.sm,
            children: [
              Icon(Icons.bolt, color: scheme.secondary),
              Expanded(
                child: Text(
                  '¿Día cansado? Usa la versión mínima',
                  style: theme.textTheme.titleLarge,
                ),
              ),
            ],
          ),
          Text(
            '${item.routine.minimumVersion!}. Cuenta igual para mantener '
            'tu racha.',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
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
