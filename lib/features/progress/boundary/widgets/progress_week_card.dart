import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../shared/labels.dart';
import '../../entity/day_outcome.dart';
import '../../entity/progress_summary.dart';

/// One circle per day of the current week, with a legend.
class ProgressWeekCard extends StatelessWidget {
  const ProgressWeekCard({super.key, required this.summary});

  final ProgressSummary summary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          Row(
            children: [
              Expanded(
                child: Text('Esta semana', style: theme.textTheme.titleLarge),
              ),
              Text(
                '${summary.weekDone}/${summary.weekTotal} días',
                style: AppNumbers.small.copyWith(color: scheme.primary),
              ),
            ],
          ),
          Row(
            spacing: AppSpacing.sm,
            children: [
              for (final (index, outcome) in summary.week.indexed)
                Expanded(child: _Day(index: index, outcome: outcome)),
            ],
          ),
          Wrap(
            spacing: AppSpacing.lg,
            runSpacing: AppSpacing.sm,
            children: [
              _LegendItem(Icons.check_circle, 'Completa', scheme.primary),
              _LegendItem(Icons.bolt, 'Mínima', scheme.secondary),
              _LegendItem(Icons.psychology, 'Reto', scheme.tertiary),
            ],
          ),
        ],
      ),
    );
  }
}

class _Day extends StatelessWidget {
  const _Day({required this.index, required this.outcome});

  final int index;
  final DayOutcome? outcome;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final label = weekdayLabels[index + 1]!;
    final (icon, color, text) = switch (outcome) {
      DayOutcome.complete => (Icons.check, scheme.primary, 'completa'),
      DayOutcome.minimum => (Icons.bolt, scheme.secondary, 'versión mínima'),
      DayOutcome.recovered => (
          Icons.psychology,
          scheme.tertiary,
          'recuperada con reto',
        ),
      DayOutcome.missed => (Icons.close, scheme.error, 'no cumplida'),
      null => (null, scheme.outlineVariant, 'sin datos'),
    };
    final filled = outcome != null && outcome != DayOutcome.missed;
    return Semantics(
      label: '$label: $text',
      child: Column(
        spacing: AppSpacing.xs,
        children: [
          Container(
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: filled ? color : scheme.surfaceContainerHighest,
              border: filled ? null : Border.all(color: color),
            ),
            child: icon == null
                ? null
                : Icon(
                    icon,
                    size: 20,
                    color: filled ? scheme.onPrimary : color,
                  ),
          ),
          Text(
            label.substring(0, 1),
            style: theme.textTheme.labelMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem(this.icon, this.label, this.color);

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.xs,
      children: [
        Icon(icon, size: 16, color: color),
        Text(label, style: Theme.of(context).textTheme.labelMedium),
      ],
    );
  }
}
