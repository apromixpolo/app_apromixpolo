import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../entity/pending_recovery.dart';

/// Offers the recovery challenge of yesterday.
class TodayRecoveryCard extends StatelessWidget {
  const TodayRecoveryCard({super.key, required this.pending});

  final PendingRecovery pending;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final count = pending.missedCount;
    return SectionCard(
      color: scheme.secondaryContainer,
      child: Row(
        spacing: AppSpacing.md,
        children: [
          Icon(Icons.psychology, color: scheme.onSecondaryContainer),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$count ${count == 1 ? 'rutina pendiente' : 'rutinas pendientes'} de ayer',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: scheme.onSecondaryContainer,
                  ),
                ),
                Text(
                  'Haz un reto breve de aprendizaje para retomar sin perder '
                  'tu racha.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.onSecondaryContainer,
                  ),
                ),
              ],
            ),
          ),
          FilledButton.icon(
            iconAlignment: IconAlignment.end,
            onPressed: () => context.push('/recovery'),
            icon: const Icon(Icons.arrow_forward),
            label: const Text('Reto'),
          ),
        ],
      ),
    );
  }
}
