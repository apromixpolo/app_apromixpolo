import 'package:material_ui/material_ui.dart';

import '../../core/widgets/section_card.dart';
import '../../data/repositories/routine_repository.dart';
import '../../domain/routine_rules.dart';
import '../routines/routine_labels.dart';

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
          _SummaryCard(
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
          _SummaryCard(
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
          const _SummaryCard(
            title: 'Concentración',
            icon: Icons.center_focus_strong,
            children: [Text('Sin sesiones aún')],
          ),
          const _SummaryCard(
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

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.title,
    required this.icon,
    required this.children,
    this.onTap,
  });

  final String title;
  final IconData icon;
  final List<Widget> children;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(title)),
              Icon(icon, size: 18),
            ],
          ),
          const SizedBox(height: 10),
          ...children,
        ],
      ),
    );
  }
}

class RoutineCard extends StatelessWidget {
  const RoutineCard({
    super.key,
    required this.item,
    required this.onOpen,
    required this.onMinimum,
  });

  final TodayRoutine item;
  final VoidCallback onOpen;
  final VoidCallback onMinimum;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final routine = item.routine;
    return SectionCard(
      onTap: onOpen,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Row(
            spacing: 8,
            children: [
              Tag(icon: Icons.flag, label: priorityLabels[routine.priority]!),
              if (routine.time != null)
                Tag(icon: Icons.schedule, label: routine.time!),
            ],
          ),
          Text(routine.name, style: theme.textTheme.titleMedium),
          if (routine.reason != null) Text('Motivo: ${routine.reason}'),
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: Text(
                  routine.minimumVersion == null
                      ? ''
                      : 'Versión mínima: ${routine.minimumVersion}',
                ),
              ),
              if (item.subtasks.isNotEmpty)
                Text('${item.completedSubtasks}/${item.subtasks.length}'),
            ],
          ),
          if (!item.status.isCompleted)
            Row(
              spacing: 8,
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: onOpen,
                    icon: const Icon(Icons.play_arrow),
                    label: const Text('Empezar'),
                  ),
                ),
                if (routine.minimumVersion != null)
                  OutlinedButton(
                    onPressed: onMinimum,
                    child: const Text('Mínima'),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
