import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/section_card.dart';
import '../../controller/focus_providers.dart';
import '../../controller/focus_timer_controller.dart';
import '../../entity/focus_mode.dart';

/// Apps that will be paused during the current session.
class FocusBlockedAppsCard extends ConsumerWidget {
  const FocusBlockedAppsCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (:mode, :routineId) = ref.watch(
      focusTimerProvider.select((s) => (mode: s.mode, routineId: s.routineId)),
    );
    final blocked = ref.watch(focusBlockedAppsProvider(routineId));
    final isRest = mode == FocusMode.rest;

    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Row(
            children: [
              const Expanded(child: Text('Apps limitadas ahora')),
              if (!isRest) Text('${blocked.length} en pausa'),
            ],
          ),
          if (isRest)
            const Text('Durante el descanso no se pausa ninguna app.')
          else if (blocked.isEmpty)
            const Text(
              'Aún no hay apps. Agrégalas a la lista negra desde Uso o '
              'a tu rutina.',
            )
          else ...[
            const Text(
              'Si abres una durante la sesión verás una pausa. '
              'Podrás continuar si de verdad lo necesitas.',
            ),
            Wrap(
              spacing: 8,
              children: [
                for (final app in blocked)
                  Tag(icon: Icons.block, label: app.name),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
