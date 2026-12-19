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
class FocusPage extends ConsumerStatefulWidget {
  const FocusPage({super.key, this.routineId});

  /// Routine to focus on, when the page is opened from its detail.
  final int? routineId;

  @override
  ConsumerState<FocusPage> createState() => _FocusPageState();
}

class _FocusPageState extends ConsumerState<FocusPage> {
  @override
  void initState() {
    super.initState();
    _selectRoutine();
  }

  @override
  void didUpdateWidget(FocusPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.routineId != oldWidget.routineId) _selectRoutine();
  }

  /// Changing a provider while the tree builds is not allowed, so it waits
  /// for the first frame.
  void _selectRoutine() {
    final id = widget.routineId;
    if (id == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(focusTimerProvider.notifier).select(routineId: id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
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
