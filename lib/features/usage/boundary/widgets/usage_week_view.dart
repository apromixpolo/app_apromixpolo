import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/section_card.dart';
import '../../../routines/routine_labels.dart';
import '../../controller/usage_view_controller.dart';
import '../../entity/usage_summaries.dart';

/// Bars with the usage of each day of the week.
class UsageWeekView extends ConsumerWidget {
  const UsageWeekView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref.watch(usageWeekSummaryProvider).when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => Text('Error: $error'),
          data: (summary) => _WeekCard(summary: summary),
        );
  }
}

class _WeekCard extends StatelessWidget {
  const _WeekCard({required this.summary});

  final UsageWeekSummary summary;

  static const _barHeight = 110.0;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final highest = summary.highest;

    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          Row(
            children: [
              const Expanded(child: Text('Uso diario de la semana')),
              Text('Prom. ${formatMinutes(summary.average)}'),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            spacing: 8,
            children: [
              for (final (i, t) in summary.days.indexed)
                Expanded(
                  child: Semantics(
                    label: '${weekdayLabels[i + 1]}: '
                        '${formatMinutes(t.total)}',
                    child: Column(
                      spacing: 4,
                      children: [
                        SizedBox(
                          height: _barHeight,
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  _segment(
                                    t.distracts + t.other,
                                    highest,
                                    scheme.secondary,
                                  ),
                                  _segment(t.helps, highest, scheme.primary),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Text(weekdayLabels[i + 1]!),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          const Wrap(
            spacing: 16,
            children: [
              Text('▮ Ayudan'),
              Text('▮ Distraen y otras'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _segment(int minutes, int highest, Color color) => SizedBox(
        width: double.infinity,
        height: _barHeight * minutes / highest,
        child: ColoredBox(color: color),
      );
}
