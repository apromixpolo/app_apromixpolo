import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/section_card.dart';
import '../../entity/focus_record.dart';
import '../../entity/focus_status.dart';

/// One finished session in the list of today.
class FocusRecordTile extends StatelessWidget {
  const FocusRecordTile({super.key, required this.record});

  final FocusRecord record;

  @override
  Widget build(BuildContext context) {
    final session = record.session;
    final status = record.status == FocusStatus.completed
        ? 'Completada'
        : 'Interrumpida';
    return SectionCard(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(record.routineName ?? 'Sesión libre'),
                Text('${session.startedAt.substring(11, 16)} · $status'),
              ],
            ),
          ),
          Text('${session.actualMinutes ?? 0} min'),
        ],
      ),
    );
  }
}
