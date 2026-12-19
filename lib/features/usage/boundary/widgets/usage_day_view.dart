import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/pill_tabs.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../shared/labels.dart';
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

    final scheme = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.md,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      date == today ? 'Total hoy' : 'Total',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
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
                style: AppNumbers.metric.copyWith(color: scheme.onSurface),
              ),
              UsageSplitBar(totals: totals),
              Row(
                spacing: AppSpacing.sm,
                children: [
                  UsageTotalTile(
                    Icons.thumb_up,
                    'Ayudan',
                    totals.helps,
                    color: scheme.primary,
                  ),
                  UsageTotalTile(
                    Icons.block,
                    'Distraen',
                    totals.distracts,
                    color: scheme.secondary,
                  ),
                  UsageTotalTile(
                    Icons.apps,
                    'Otras',
                    totals.other,
                    color: scheme.outline,
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Expanded(
              child: Text('Por aplicación', style: theme.textTheme.titleLarge),
            ),
            Text(
              'Clasificación por rutina',
              style: theme.textTheme.labelMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        PillTabs<UsageFilter>(
          tabs: [
            PillTab(
              value: UsageFilter.all,
              label: 'Todas (${summary.apps.length})',
            ),
            PillTab(
              value: UsageFilter.helps,
              label: 'Ayudan (${summary.helpsCount})',
            ),
            PillTab(
              value: UsageFilter.distracts,
              label: 'Distraen (${summary.distractsCount})',
            ),
          ],
          selected: filter,
          onSelected: ref.read(usageViewProvider.notifier).setFilter,
        ),
        const SizedBox(height: AppSpacing.md),
        if (summary.apps.isEmpty)
          Padding(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: Text(
              'No hay uso registrado este día.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ),
        for (final usage in shown)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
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
