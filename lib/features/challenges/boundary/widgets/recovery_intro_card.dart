import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../shared/labels.dart';
import '../../entity/recovery_challenge.dart';
import '../../service/recovery_rules.dart';

/// What was missed, how the level is set and the deadline.
class RecoveryIntroCard extends StatelessWidget {
  const RecoveryIntroCard({super.key, required this.challenge});

  final RecoveryChallenge challenge;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: scheme.onSurfaceVariant,
    );
    final level = levelOfPriority(challenge.priority);
    final priority = priorityLabels[challenge.priority]!;
    final due = challenge.dueAt;
    String two(int n) => n.toString().padLeft(2, '0');
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Row(
            children: [
              Icon(Icons.local_fire_department, color: scheme.primary),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  'Constancia, no perfección',
                  style: theme.textTheme.titleMedium,
                ),
              ),
              Tag(icon: Icons.flag, label: '$priority → Nivel $level'),
            ],
          ),
          Text(
            'Ayer no se completó "${challenge.routineName}"',
            style: theme.textTheme.headlineMedium,
          ),
          Text(
            'El nivel del reto depende de la prioridad de la rutina '
            'pendiente (baja 5 min, media 10 min, alta 15 min). '
            'Por ser prioridad ${priority.toLowerCase()}, te corresponde '
            'nivel $level.',
            style: muted,
          ),
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: scheme.surfaceContainer,
              borderRadius: BorderRadius.circular(AppShapes.field),
            ),
            child: Row(
              spacing: AppSpacing.md,
              children: [
                Icon(Icons.event_available, color: scheme.primary),
                Expanded(
                  child: Text(
                    'Plazo para completarlo',
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
                Text(
                  '${relativeDate(due, DateTime.now())} · '
                  '${two(due.hour)}:${two(due.minute)}',
                  style: AppNumbers.small,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
