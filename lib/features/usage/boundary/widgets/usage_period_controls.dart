import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../controller/usage_view_controller.dart';
import 'usage_labels.dart';

/// Day or week switch and the arrows to move between periods.
class UsagePeriodControls extends ConsumerWidget {
  const UsagePeriodControls({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (:week, :date, :today, :canGoForward) = ref.watch(
      usageViewProvider.select(
        (s) => (
          week: s.week,
          date: s.date,
          today: s.today,
          canGoForward: s.canGoForward,
        ),
      ),
    );
    final controller = ref.read(usageViewProvider.notifier);
    return Row(
      spacing: 8,
      children: [
        SegmentedButton<bool>(
          showSelectedIcon: false,
          segments: const [
            ButtonSegment(value: false, label: Text('Día')),
            ButtonSegment(value: true, label: Text('Semana')),
          ],
          selected: {week},
          onSelectionChanged: (v) => controller.setWeek(v.first),
        ),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left),
                tooltip: week ? 'Semana anterior' : 'Día anterior',
                onPressed: () => controller.move(-1),
              ),
              Text(usagePeriodLabel(date: date, today: today, week: week)),
              IconButton(
                icon: const Icon(Icons.chevron_right),
                tooltip: week ? 'Semana siguiente' : 'Día siguiente',
                onPressed: canGoForward ? () => controller.move(1) : null,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
