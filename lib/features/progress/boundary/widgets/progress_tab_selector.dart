import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../controller/progress_tab_controller.dart';

/// Switch between Rendimiento and Línea de tiempo.
class ProgressTabSelector extends ConsumerWidget {
  const ProgressTabSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timeline = ref.watch(progressShowTimelineProvider);
    return SegmentedButton<bool>(
      showSelectedIcon: false,
      segments: const [
        ButtonSegment(
          value: false,
          icon: Icon(Icons.bar_chart),
          label: Text('Rendimiento'),
        ),
        ButtonSegment(
          value: true,
          icon: Icon(Icons.timeline),
          label: Text('Línea de tiempo'),
        ),
      ],
      selected: {timeline},
      onSelectionChanged: (value) => ref
          .read(progressShowTimelineProvider.notifier)
          .showTimeline(value.first),
    );
  }
}
