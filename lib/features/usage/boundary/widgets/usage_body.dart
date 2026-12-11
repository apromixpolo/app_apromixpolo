import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../controller/usage_view_controller.dart';
import 'usage_day_view.dart';
import 'usage_week_view.dart';

/// Day or week view, depending on the switch.
class UsageBody extends ConsumerWidget {
  const UsageBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final week = ref.watch(usageViewProvider.select((s) => s.week));
    return week ? const UsageWeekView() : const UsageDayView();
  }
}
