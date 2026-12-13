import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/section_card.dart';
import '../../../routines/routine_labels.dart';
import '../../entity/progress_focus_session.dart';

/// Focus time of the week and the latest sessions.
class ProgressFocusCard extends StatelessWidget {
  const ProgressFocusCard({
    super.key,
    required this.sessions,
    required this.totalMinutes,
  });

  final List<ProgressFocusSession> sessions;
  final int totalMinutes;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    String two(int n) => n.toString().padLeft(2, '0');
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Row(
            children: [
              const Expanded(child: Text('Tracker de concentración')),
              Text('${formatMinutes(totalMinutes)} sem'),
            ],
          ),
          if (sessions.isEmpty) const Text('Aún no hay sesiones esta semana.'),
          for (final session in sessions.take(3))
            SectionCard(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(session.routineName ?? 'Sesión libre'),
                        Text(
                          '${relativeDate(session.startedAt, now)}'
                          ' · ${two(session.startedAt.hour)}:'
                          '${two(session.startedAt.minute)}'
                          ' · ${session.isBlock ? 'Bloque' : 'Pomodoro'}',
                        ),
                      ],
                    ),
                  ),
                  Text('${session.minutes} min'),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
