import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/pill_tabs.dart';
import '../../controller/progress_tab_controller.dart';

/// Switch between Rendimiento and Línea de tiempo.
class ProgressTabSelector extends ConsumerWidget {
  const ProgressTabSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timeline = ref.watch(progressShowTimelineProvider);
    return PillTabs<bool>(
      tabs: const [
        PillTab(value: false, label: 'Rendimiento', icon: Icons.bar_chart),
        PillTab(value: true, label: 'Línea de tiempo', icon: Icons.timeline),
      ],
      selected: timeline,
      onSelected: (value) =>
          ref.read(progressShowTimelineProvider.notifier).showTimeline(value),
    );
  }
}
