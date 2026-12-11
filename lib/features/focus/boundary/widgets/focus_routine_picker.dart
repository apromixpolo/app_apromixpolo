import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/section_card.dart';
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
            const Expanded(child: Text('Enfoque en:')),
            Text(routineId == null ? 'Sesión libre' : 'Rutina'),
          ],
        ),
        Wrap(
          spacing: 8,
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
        SectionCard(
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Sesión actual'),
                    Text(
                      selectedName ?? 'Sesión libre',
                      style: theme.textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.menu_book),
            ],
          ),
        ),
      ],
    );
  }
}
