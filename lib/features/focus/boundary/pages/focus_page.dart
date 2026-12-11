import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../controller/focus_timer_controller.dart';
import '../dialogs/focus_flows.dart';
import '../widgets/focus_blocked_apps_card.dart';
import '../widgets/focus_mode_selector.dart';
import '../widgets/focus_records_card.dart';
import '../widgets/focus_timer_card.dart';

/// Pomodoro timer and the focus records of the day. The page itself watches
/// nothing: each widget below reads only the part of the state it shows.
class FocusPage extends ConsumerWidget {
  const FocusPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(focusTimerProvider.select((s) => s.finished), (_, finished) {
      if (finished) FocusFlows.onFinished(context, ref);
    });

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: const [
        _Header(),
        SizedBox(height: 16),
        FocusModeSelector(),
        SizedBox(height: 12),
        FocusTimerCard(),
        SizedBox(height: 12),
        FocusBlockedAppsCard(),
        SizedBox(height: 12),
        FocusRecordsCard(),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Concentración',
          style: Theme.of(context)
              .textTheme
              .headlineMedium
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        const Text('Pomodoro y registro'),
      ],
    );
  }
}
