import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/section_card.dart';
import '../../../routines/routine_labels.dart';
import '../../entity/day_outcome.dart';
import '../../entity/progress_summary.dart';

/// One bar per day of the current week.
class ProgressWeekCard extends StatelessWidget {
  const ProgressWeekCard({super.key, required this.summary});

  final ProgressSummary summary;

  static const _barHeight = 96.0;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          Row(
            children: [
              const Expanded(child: Text('Esta semana')),
              Text('${summary.weekDone}/${summary.weekTotal} días'),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            spacing: 8,
            children: [
              for (final (index, outcome) in summary.week.indexed)
                Expanded(
                  child: Semantics(
                    label: '${weekdayLabels[index + 1]}: ${switch (outcome) {
                      DayOutcome.complete => 'completa',
                      DayOutcome.minimum => 'versión mínima',
                      DayOutcome.missed => 'no cumplida',
                      null => 'sin datos',
                    }}',
                    child: Column(
                      spacing: 4,
                      children: [
                        SizedBox(
                          height: _barHeight,
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: Container(
                              height: _barHeight *
                                  switch (outcome) {
                                    DayOutcome.complete => 1.0,
                                    DayOutcome.minimum => 0.65,
                                    _ => 0.12,
                                  },
                              decoration: BoxDecoration(
                                color: switch (outcome) {
                                  DayOutcome.complete => scheme.primary,
                                  DayOutcome.minimum =>
                                    scheme.primaryContainer,
                                  _ => scheme.surfaceContainerHighest,
                                },
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ),
                        Text(weekdayLabels[index + 1]!),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          const Wrap(
            spacing: 16,
            children: [
              Text('● Completa'),
              Text('◐ Mínima'),
              Text('▁ Sin cumplir o sin datos'),
            ],
          ),
        ],
      ),
    );
  }
}
