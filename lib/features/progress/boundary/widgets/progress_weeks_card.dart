import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/section_card.dart';
import '../../entity/progress_summary.dart';

/// Consistency of each of the last 4 weeks and the trend.
class ProgressWeeksCard extends StatelessWidget {
  const ProgressWeeksCard({super.key, required this.summary});

  final ProgressSummary summary;

  @override
  Widget build(BuildContext context) {
    final trend = summary.trend;
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Row(
            children: [
              const Expanded(child: Text('Últimas 4 semanas')),
              if (trend != null)
                Text('Tendencia ${trend >= 0 ? '+' : ''}$trend%'),
            ],
          ),
          for (final (index, value) in summary.weeks.indexed)
            Row(
              spacing: 12,
              children: [
                Text('Sem ${index + 1}'),
                Expanded(child: LinearProgressIndicator(value: value ?? 0)),
                SizedBox(
                  width: 40,
                  child: Text(
                    value == null ? '—' : '${(value * 100).round()}%',
                    textAlign: TextAlign.end,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
