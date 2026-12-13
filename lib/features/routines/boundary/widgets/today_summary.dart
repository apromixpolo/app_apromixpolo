import 'package:material_ui/material_ui.dart';

import '../../../../shared/labels.dart';
import '../../entity/board_column.dart';
import '../../entity/today_routine.dart';
import 'today_summary_card.dart';

/// Four summary cards. Streak, focus and social data arrive in later phases,
/// so they show an empty state instead of sample numbers.
class TodaySummary extends StatelessWidget {
  const TodaySummary({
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
    final scheme = Theme.of(context).colorScheme;
    final done = items.where((i) => i.status.isCompleted).length;
    final inProgress =
        items.where((i) => i.column == BoardColumn.inProgress).length;
    final next = this.next;

    return Column(
      spacing: 12,
      children: [
        _pair(
          TodaySummaryCard(
            title: 'Racha · 0 días',
            icon: Icons.local_fire_department,
            children: [
              Wrap(
                spacing: 5,
                runSpacing: 5,
                children: [
                  for (var i = 0; i < 28; i++)
                    CircleAvatar(
                      radius: 5,
                      backgroundColor: scheme.surfaceContainerHighest,
                    ),
                ],
              ),
            ],
          ),
          TodaySummaryCard(
            title: 'Rutinas hoy',
            icon: Icons.checklist,
            onTap: next == null ? null : () => onOpen(next),
            children: [
              if (next != null) ...[
                Text('Sigue', style: TextStyle(color: scheme.primary)),
                Text(
                  next.routine.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                Text(
                  [
                    ?next.routine.time,
                    priorityLabels[next.routine.priority]!,
                  ].join(' · '),
                ),
                if (next.routine.minimumVersion != null)
                  Text(
                    'Mínimo: ${next.routine.minimumVersion}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
              ] else
                Text(items.isEmpty ? 'Sin rutinas' : '¡Listo por hoy!'),
              const SizedBox(height: 8),
              Text('$done/${items.length} · $inProgress en curso'),
              const SizedBox(height: 4),
              LinearProgressIndicator(
                value: items.isEmpty ? 0 : done / items.length,
              ),
            ],
          ),
        ),
        _pair(
          const TodaySummaryCard(
            title: 'Concentración',
            icon: Icons.center_focus_strong,
            children: [Text('Sin sesiones aún')],
          ),
          const TodaySummaryCard(
            title: 'Redes sociales',
            icon: Icons.hourglass_bottom,
            children: [Text('Sin datos aún')],
          ),
        ),
      ],
    );
  }

  Widget _pair(Widget left, Widget right) => IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
          children: [Expanded(child: left), Expanded(child: right)],
        ),
      );
}
