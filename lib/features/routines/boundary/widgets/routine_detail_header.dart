import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/section_card.dart';
import '../../../../shared/labels.dart';
import '../../entity/board_column.dart';
import '../../entity/today_routine.dart';

/// Priority, time, column and name of the routine.
class RoutineDetailHeader extends StatelessWidget {
  const RoutineDetailHeader({super.key, required this.item});

  final TodayRoutine item;

  @override
  Widget build(BuildContext context) {
    final routine = item.routine;
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Tag(icon: Icons.flag, label: priorityLabels[routine.priority]!),
              if (routine.time != null)
                Tag(icon: Icons.schedule, label: routine.time!),
              Tag(
                icon: Icons.timelapse,
                label: switch (item.column) {
                  BoardColumn.todo => 'Por hacer',
                  BoardColumn.inProgress => 'En curso',
                  BoardColumn.done => 'Hecho',
                },
              ),
            ],
          ),
          Text(
            routine.name,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          if (routine.reason != null) Text('Motivo: ${routine.reason}'),
        ],
      ),
    );
  }
}
