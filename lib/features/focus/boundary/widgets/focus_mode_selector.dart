import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/pill_tabs.dart';
import '../../controller/focus_timer_controller.dart';
import '../../entity/focus_mode.dart';

/// Chooses between focus, rest and block. Locked once the timer started.
class FocusModeSelector extends ConsumerWidget {
  const FocusModeSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (:mode, :active) = ref.watch(
      focusTimerProvider.select((s) => (mode: s.mode, active: s.active)),
    );
    return PillTabs<FocusMode>(
      enabled: !active,
      tabs: [
        for (final option in FocusMode.values)
          PillTab(
            value: option,
            label: '${option.label} ${option.minutes}m',
          ),
      ],
      selected: mode,
      onSelected: (value) =>
          ref.read(focusTimerProvider.notifier).select(mode: value),
    );
  }
}
