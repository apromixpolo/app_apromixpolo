import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/page_title.dart';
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
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.pageMargin,
        AppSpacing.sm,
        AppSpacing.pageMargin,
        AppSpacing.xl,
      ),
      children: const [
        PageTitle(title: 'Concentración', subtitle: 'Pomodoro y registro'),
        SizedBox(height: AppSpacing.lg),
        FocusModeSelector(),
        SizedBox(height: AppSpacing.lg),
        FocusTimerCard(),
        SizedBox(height: AppSpacing.lg),
        FocusBlockedAppsCard(),
        SizedBox(height: AppSpacing.lg),
        FocusRecordsCard(),
      ],
    );
  }
}
