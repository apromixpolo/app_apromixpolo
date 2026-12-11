import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../controller/focus_timer_controller.dart';
import '../dialogs/focus_flows.dart';

/// Start, pause, resume and exit buttons.
class FocusControls extends ConsumerWidget {
  const FocusControls({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (:running, :active) = ref.watch(
      focusTimerProvider.select((s) => (running: s.running, active: s.active)),
    );
    return Row(
      spacing: 8,
      children: [
        Expanded(
          child: FilledButton.icon(
            onPressed: running
                ? ref.read(focusTimerProvider.notifier).pause
                : () => FocusFlows.start(context, ref),
            icon: Icon(running ? Icons.pause : Icons.play_arrow),
            label: Text(
              running
                  ? 'Pausar'
                  : active
                      ? 'Reanudar'
                      : 'Iniciar',
            ),
          ),
        ),
        if (active)
          OutlinedButton.icon(
            onPressed: () => FocusFlows.confirmExit(context, ref),
            icon: const Icon(Icons.logout),
            label: const Text('Salir'),
          ),
      ],
    );
  }
}
