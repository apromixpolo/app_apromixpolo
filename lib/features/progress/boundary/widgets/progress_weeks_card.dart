import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../entity/progress_summary.dart';

/// Consistency of each of the last 4 weeks and the trend.
class ProgressWeeksCard extends StatelessWidget {
  const ProgressWeeksCard({super.key, required this.summary});

  final ProgressSummary summary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final trend = summary.trend;
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Últimas 4 semanas',
                  style: theme.textTheme.titleLarge,
                ),
              ),
              if (trend != null)
                Text(
                  'Tendencia ${trend >= 0 ? '+' : ''}$trend%',
                  style: AppNumbers.small.copyWith(color: scheme.primary),
                ),
            ],
          ),
          for (final (index, value) in summary.weeks.indexed)
            Row(
              spacing: AppSpacing.md,
              children: [
                SizedBox(
                  width: 48,
                  child: Text(
                    'Sem ${index + 1}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: value ?? 0,
                      minHeight: 10,
                      backgroundColor: scheme.surfaceContainerHighest,
                    ),
                  ),
                ),
                SizedBox(
                  width: 44,
                  child: Text(
                    value == null ? '—' : '${(value * 100).round()}%',
                    textAlign: TextAlign.end,
                    style: AppNumbers.small,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
