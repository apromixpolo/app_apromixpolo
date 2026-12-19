import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../controller/focus_providers.dart';
import '../../controller/focus_timer_controller.dart';

/// Chooses what to focus on and shows the current session.
class FocusRoutinePicker extends ConsumerWidget {
  const FocusRoutinePicker({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final (:routineId, :active) = ref.watch(
      focusTimerProvider.select((s) => (routineId: s.routineId, active: s.active)),
    );
    final routines = ref.watch(focusRoutinesProvider);
    final controller = ref.read(focusTimerProvider.notifier);
    final selectedName = routines
        .where((r) => r.id == routineId)
        .map((r) => r.name)
        .firstOrNull;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Enfoque en:',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            Text(
              routineId == null ? 'Sesión libre' : 'Rutina',
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
          ],
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final routine in routines)
              ChoiceChip(
                label: Text(routine.name),
                selected: routineId == routine.id,
                onSelected: active
                    ? null
                    : (_) => controller.select(routineId: routine.id),
              ),
            ChoiceChip(
              label: const Text('Sesión libre'),
              selected: routineId == null,
              onSelected: active ? null : (_) => controller.select(free: true),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainer,
            borderRadius: BorderRadius.circular(AppShapes.field),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Sesión actual',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    Text(
                      selectedName ?? 'Sesión libre',
                      style: theme.textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
              Icon(Icons.menu_book, color: theme.colorScheme.primary),
            ],
          ),
        ),
      ],
    );
  }
}
