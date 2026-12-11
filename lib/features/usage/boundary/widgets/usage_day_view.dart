import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/section_card.dart';
import '../../../routines/routine_labels.dart';
import '../../controller/usage_providers.dart';
import '../../controller/usage_view_controller.dart';
import '../../entity/usage_filter.dart';
import '../../entity/usage_summaries.dart';
import '../dialogs/usage_app_sheet.dart';
import 'usage_app_tile.dart';
import 'usage_split_bar.dart';
import 'usage_total_tile.dart';

/// Totals of the chosen day and the list of apps.
class UsageDayView extends ConsumerWidget {
  const UsageDayView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref.watch(usageDaySummaryProvider).when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => Text('Error: $error'),
          data: (summary) => _DayContent(summary: summary),
        );
  }
}

class _DayContent extends ConsumerWidget {
  const _DayContent({required this.summary});

  final UsageDaySummary summary;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final (:date, :today, :filter) = ref.watch(
      usageViewProvider.select(
        (s) => (date: s.date, today: s.today, filter: s.filter),
      ),
    );
    final totals = summary.totals;
    final shown = ref
        .read(usageStatsServiceProvider)
        .filterApps(summary.apps, filter);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 10,
            children: [
              Row(
                children: [
                  Expanded(child: Text(date == today ? 'Total hoy' : 'Total')),
                  if (summary.before > 0)
                    Tag(
                      icon: summary.diff <= 0
                          ? Icons.trending_down
                          : Icons.trending_up,
                      label: '${summary.diff > 0 ? '+' : '−'}'
                          '${formatMinutes(summary.diff.abs())} vs ayer',
                    ),
                ],
              ),
              Text(
                formatMinutes(totals.total),
                style: theme.textTheme.displaySmall,
              ),
              UsageSplitBar(totals: totals),
              Row(
                spacing: 8,
                children: [
                  UsageTotalTile(Icons.thumb_up, 'Ayudan', totals.helps),
                  UsageTotalTile(Icons.block, 'Distraen', totals.distracts),
                  UsageTotalTile(Icons.apps, 'Otras', totals.other),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: Text(
                'Por aplicación',
                style: theme.textTheme.titleMedium,
              ),
            ),
            const Text('Clasificación por rutina'),
          ],
        ),
        const SizedBox(height: 8),
        SegmentedButton<UsageFilter>(
          showSelectedIcon: false,
          segments: [
            ButtonSegment(
              value: UsageFilter.all,
              label: Text('Todas (${summary.apps.length})'),
            ),
            ButtonSegment(
              value: UsageFilter.helps,
              label: Text('Ayudan (${summary.helpsCount})'),
            ),
            ButtonSegment(
              value: UsageFilter.distracts,
              label: Text('Distraen (${summary.distractsCount})'),
            ),
          ],
          selected: {filter},
          onSelectionChanged: (v) =>
              ref.read(usageViewProvider.notifier).setFilter(v.first),
        ),
        const SizedBox(height: 8),
        if (summary.apps.isEmpty)
          const Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'No hay uso registrado este día.',
              textAlign: TextAlign.center,
            ),
          ),
        for (final usage in shown)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: UsageAppTile(
              usage: usage,
              longest: summary.longest,
              onTap: () => UsageAppSheet.show(context, usage),
            ),
          ),
      ],
    );
  }
}
