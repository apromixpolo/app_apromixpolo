import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../controller/today_view_controller.dart';
import '../../entity/board_column.dart';

/// Por hacer, En curso and Hecho, with how many routines each has.
class TodayColumnSelector extends ConsumerWidget {
  const TodayColumnSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final column = ref.watch(todayColumnProvider);
    final counts = ref.watch(todayColumnCountsProvider);
    return SegmentedButton<BoardColumn>(
      showSelectedIcon: false,
      segments: [
        for (final (value, label) in const [
          (BoardColumn.todo, 'Por hacer'),
          (BoardColumn.inProgress, 'En curso'),
          (BoardColumn.done, 'Hecho'),
        ])
          ButtonSegment(value: value, label: Text('$label (${counts[value]})')),
      ],
      selected: {column},
      onSelectionChanged: (value) =>
          ref.read(todayColumnProvider.notifier).select(value.first),
    );
  }
}
