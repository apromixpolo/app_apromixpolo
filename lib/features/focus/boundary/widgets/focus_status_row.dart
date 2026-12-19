import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/section_card.dart';
import '../../controller/focus_providers.dart';
import '../../controller/focus_timer_controller.dart';
import '../../entity/focus_mode.dart';
import '../../service/focus_rules.dart';

/// Cycle label on the left and timer status on the right.
class FocusStatusRow extends ConsumerWidget {
  const FocusStatusRow({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (:mode, :running, :active) = ref.watch(
      focusTimerProvider.select(
        (s) => (mode: s.mode, running: s.running, active: s.active),
      ),
    );
    final completed = ref.watch(
      focusSummaryProvider.select((s) => s.completedSessions),
    );
    return Row(
      children: [
        Tag(
          icon: Icons.timer_outlined,
          label: mode == FocusMode.rest
              ? 'Descanso'
              : 'Ciclo ${cycleNumber(completed)} de 4',
        ),
        const Spacer(),
        Text(
          running
              ? 'En curso'
              : active
                  ? 'En pausa'
                  : 'Listo',
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: Theme.of(context).colorScheme.primary,
              ),
        ),
      ],
    );
  }
}
