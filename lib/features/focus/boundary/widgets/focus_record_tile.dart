import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../entity/focus_record.dart';
import '../../entity/focus_status.dart';

/// One finished session in the list of today.
class FocusRecordTile extends StatelessWidget {
  const FocusRecordTile({super.key, required this.record});

  final FocusRecord record;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final session = record.session;
    final status = record.status == FocusStatus.completed
        ? 'Completada'
        : 'Interrumpida';
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: scheme.surfaceContainer,
        borderRadius: BorderRadius.circular(AppShapes.field),
      ),
      child: Row(
        spacing: AppSpacing.md,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  record.routineName ?? 'Sesión libre',
                  style: theme.textTheme.titleMedium,
                ),
                Text(
                  '${session.startedAt.substring(11, 16)} · $status',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Text('${session.actualMinutes ?? 0} min', style: AppNumbers.small),
        ],
      ),
    );
  }
}
