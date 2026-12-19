import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../controller/focus_timer_controller.dart';
import '../../entity/focus_mode.dart';
import 'focus_clock.dart';
import 'focus_controls.dart';
import 'focus_routine_picker.dart';
import 'focus_status_row.dart';

/// Main card: status, clock, what to focus on and the buttons.
/// Each part watches only what it needs, so this one rebuilds only when
/// switching to or from a rest.
class FocusTimerCard extends ConsumerWidget {
  const FocusTimerCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isRest = ref.watch(
      focusTimerProvider.select((s) => s.mode == FocusMode.rest),
    );
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          const FocusStatusRow(),
          const FocusClock(),
          if (!isRest) const FocusRoutinePicker(),
          const FocusControls(),
        ],
      ),
    );
  }
}
