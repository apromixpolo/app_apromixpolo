import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../shared/labels.dart';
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
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final now = DateTime.now();
    String two(int n) => n.toString().padLeft(2, '0');
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.sm,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Tracker de concentración',
                  style: theme.textTheme.titleLarge,
                ),
              ),
              Text(
                '${formatMinutes(totalMinutes)} sem',
                style: AppNumbers.small.copyWith(color: scheme.primary),
              ),
            ],
          ),
          if (sessions.isEmpty)
            Text(
              'Aún no hay sesiones esta semana.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          for (final session in sessions.take(3))
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: scheme.surfaceContainer,
                borderRadius: BorderRadius.circular(AppShapes.field),
              ),
              child: Row(
                spacing: AppSpacing.md,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          session.routineName ?? 'Sesión libre',
                          style: theme.textTheme.titleMedium,
                        ),
                        Text(
                          '${relativeDate(session.startedAt, now)}'
                          ' · ${two(session.startedAt.hour)}:'
                          '${two(session.startedAt.minute)}'
                          ' · ${session.isBlock ? 'Bloque' : 'Pomodoro'}',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text('${session.minutes} min', style: AppNumbers.small),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
