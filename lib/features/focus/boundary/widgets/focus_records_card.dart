import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../controller/focus_providers.dart';
import 'focus_record_tile.dart';

/// Sessions finished today and the total minutes.
class FocusRecordsCard extends ConsumerWidget {
  const FocusRecordsCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final records = ref.watch(todayFocusProvider).value ?? const [];
    final totalMinutes = ref.watch(
      focusSummaryProvider.select((s) => s.totalMinutes),
    );
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.sm,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Registros de hoy',
                  style: theme.textTheme.titleLarge,
                ),
              ),
              Text(
                '$totalMinutes min total',
                style: AppNumbers.small.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
            ],
          ),
          if (records.isEmpty)
            Text(
              'Aún no hay sesiones hoy. Empieza una y quedará aquí.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          for (final record in records) FocusRecordTile(record: record),
        ],
      ),
    );
  }
}
