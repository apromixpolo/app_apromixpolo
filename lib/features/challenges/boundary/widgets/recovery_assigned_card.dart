import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../shared/labels.dart';
import '../../entity/recovery_challenge.dart';
import '../../service/recovery_rules.dart';

/// The challenge that was given and what to do.
class RecoveryAssignedCard extends StatelessWidget {
  const RecoveryAssignedCard({super.key, required this.challenge});

  final RecoveryChallenge challenge;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final level = levelOfPriority(challenge.priority);
    final minutes = minutesOfLevel(level);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.md,
      children: [
        Row(
          children: [
            Expanded(
              child: Text('Reto asignado', style: theme.textTheme.titleLarge),
            ),
            Text(
              'Nivel $level · $minutes min',
              style: AppNumbers.small.copyWith(color: scheme.primary),
            ),
          ],
        ),
        SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.md,
            children: [
              Row(
                spacing: AppSpacing.md,
                children: [
                  Expanded(
                    child: Text(
                      'Nivel $level · Rutina '
                      '${priorityLabels[challenge.priority]}',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  Text('$minutes min', style: AppNumbers.small),
                  Icon(Icons.check_circle, color: scheme.primary),
                ],
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.md,
                children: [
                  Icon(Icons.history_edu, color: scheme.primary),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          challenge.title,
                          style: theme.textTheme.titleMedium,
                        ),
                        Text(
                          challenge.instruction,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
