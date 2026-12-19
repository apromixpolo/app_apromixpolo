import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../entity/progress_summary.dart';

/// Current streak, best streak and monthly consistency.
class ProgressStreakCard extends StatelessWidget {
  const ProgressStreakCard({super.key, required this.summary});

  final ProgressSummary summary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final days = summary.currentStreak;
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Racha de constancia',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    Text(
                      '$days ${days == 1 ? 'día' : 'días'}',
                      style: AppNumbers.metric.copyWith(
                        color: scheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.local_fire_department,
                size: 40,
                color: scheme.primary,
              ),
            ],
          ),
          Text(
            summary.monthTotal == 0
                ? 'Aún no hay días con rutinas.'
                : '${summary.monthDone} de ${summary.monthTotal} días con '
                    'avance o versión mínima.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          Row(
            spacing: AppSpacing.md,
            children: [
              Expanded(
                child: _Figure('Mejor racha', '${summary.bestStreak} días'),
              ),
              Expanded(
                child: _Figure(
                  'Constancia mensual',
                  '${summary.monthPercent}%',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Figure extends StatelessWidget {
  const _Figure(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(AppShapes.field),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          Text(value, style: AppNumbers.small.copyWith(fontSize: 20)),
        ],
      ),
    );
  }
}
