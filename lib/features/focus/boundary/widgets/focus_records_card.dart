import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/section_card.dart';
import '../../controller/focus_providers.dart';
import 'focus_record_tile.dart';

/// Sessions finished today and the total minutes.
class FocusRecordsCard extends ConsumerWidget {
  const FocusRecordsCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final records = ref.watch(todayFocusProvider).value ?? const [];
    final totalMinutes = ref.watch(
      focusSummaryProvider.select((s) => s.totalMinutes),
    );
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Row(
            children: [
              const Expanded(child: Text('Registros de hoy')),
              Text('$totalMinutes min total'),
            ],
          ),
          if (records.isEmpty) const Text('Aún no hay sesiones hoy.'),
          for (final record in records) FocusRecordTile(record: record),
        ],
      ),
    );
  }
}
