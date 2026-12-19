import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../shared/routine_status.dart';
import '../../../../shared/labels.dart';
import '../../entity/timeline_entry.dart';

/// One entry of the timeline.
class ProgressTimelineTile extends StatelessWidget {
  const ProgressTimelineTile({
    super.key,
    required this.entry,
    required this.now,
  });

  final TimelineEntry entry;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final (icon, title) = switch (entry.status) {
      RoutineStatus.done => (Icons.check_circle, 'Cumplida'),
      RoutineStatus.minimum => (Icons.bolt, 'Versión mínima'),
      _ => (Icons.cancel_outlined, 'No cumplida'),
    };
    final detail = entry.note ??
        (entry.emotion == null
            ? null
            : 'Emoción registrada: ${entry.emotion}.');
    return SectionCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.md,
        children: [
          Icon(icon, color: theme.colorScheme.primary),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(title, style: theme.textTheme.labelLarge),
                    ),
                    Text(
                      relativeDate(entry.date, now),
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                Text(entry.routineName, style: theme.textTheme.titleMedium),
                if (detail != null) Text(detail),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
