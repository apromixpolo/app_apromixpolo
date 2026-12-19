import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../shared/labels.dart';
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
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final highest = summary.highest;

    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Uso diario de la semana',
                  style: theme.textTheme.titleLarge,
                ),
              ),
              Text(
                'Prom. ${formatMinutes(summary.average)}',
                style: AppNumbers.small.copyWith(color: scheme.primary),
              ),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            spacing: AppSpacing.sm,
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
                        Text(
                          weekdayLabels[i + 1]!,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          Wrap(
            spacing: AppSpacing.lg,
            children: [
              _Legend(Icons.thumb_up, 'Ayudan', scheme.primary),
              _Legend(Icons.block, 'Distraen y otras', scheme.secondary),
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

class _Legend extends StatelessWidget {
  const _Legend(this.icon, this.label, this.color);

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.xs,
        children: [
          Icon(icon, size: 16, color: color),
          Text(label, style: Theme.of(context).textTheme.labelMedium),
        ],
      );
}
