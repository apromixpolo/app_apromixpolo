import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../data/database/app_database.dart';
import '../../../../shared/labels.dart';

class RoutineListTile extends StatelessWidget {
  const RoutineListTile({super.key, required this.routine});

  final RoutineData routine;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(routine.name),
      subtitle: Text(
        routine.weekdays
            .split(',')
            .map((d) => weekdayLabels[int.parse(d)])
            .join(' '),
      ),
      trailing: const Icon(Icons.edit),
      onTap: () => context.push('/routines/${routine.id}/edit'),
    );
  }
}
