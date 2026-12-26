import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../shared/labels.dart';
import '../../service/routine_rules.dart';
import '../../entity/board_column.dart';
import '../../entity/today_routine.dart';
import 'today_overview_cards.dart';

/// The next routine and the day's progress, one segment per routine.
class TodayNextRoutineCard extends StatelessWidget {
  const TodayNextRoutineCard({
    super.key,
    required this.items,
    required this.next,
    required this.onOpen,
  });

  final List<TodayRoutine> items;
  final TodayRoutine? next;
  final void Function(TodayRoutine) onOpen;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final next = this.next;
    final done = items.where((i) => i.status.isCompleted).length;
    final inProgress =
        items.where((i) => i.column == BoardColumn.inProgress).length;
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: scheme.onSurfaceVariant,
    );

    return OverviewCardFrame(
      title: 'Rutinas hoy',
      trailing: Icon(Icons.checklist, size: 18, color: scheme.primary),
      onTap: next == null ? null : () => onOpen(next),
      children: [
        if (next != null) ...[
          Text('Sigue', style: TextStyle(color: scheme.primary)),
          Text(
            next.routine.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleMedium,
          ),
          Text(
            [
              ?periodLabel(next.routine.time, next.routine.endTime),
              priorityLabels[next.routine.priority]!,
            ].join(' · '),
            style: muted,
          ),
          if (next.routine.minimumVersion != null)
            Text(
              'Mínimo: ${next.routine.minimumVersion}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: muted,
            ),
        ] else
          Text(items.isEmpty ? 'Sin rutinas' : '¡Listo por hoy!'),
        const Spacer(),
        Row(
          children: [
            Text('$done/${items.length}', style: AppNumbers.small),
            const Spacer(),
            Text('$inProgress en curso', style: muted),
          ],
        ),
        _SegmentedBar(done: done, total: items.length),
      ],
    );
  }
}

class _SegmentedBar extends StatelessWidget {
  const _SegmentedBar({required this.done, required this.total});

  final int done;
  final int total;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    if (total == 0) {
      return Container(
        height: 6,
        decoration: BoxDecoration(
          color: scheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(999),
        ),
      );
    }
    return Row(
      spacing: 4,
      children: [
        for (var i = 0; i < total; i++)
          Expanded(
            child: Container(
              height: 6,
              decoration: BoxDecoration(
                color: i < done ? scheme.primary : scheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
      ],
    );
  }
}
