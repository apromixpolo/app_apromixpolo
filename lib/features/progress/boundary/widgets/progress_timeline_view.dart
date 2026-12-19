import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../entity/timeline_entry.dart';
import 'progress_timeline_tile.dart';

/// Línea de tiempo tab: routines done and not done, newest first.
class ProgressTimelineView extends StatelessWidget {
  const ProgressTimelineView({super.key, required this.entries});

  final List<TimelineEntry> entries;

  @override
  Widget build(BuildContext context) {
    if (entries.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(24),
        child: Text(
          'Aquí aparecerán tus rutinas cumplidas y no cumplidas.',
          textAlign: TextAlign.center,
        ),
      );
    }
    final now = DateTime.now();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final entry in entries)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: ProgressTimelineTile(entry: entry, now: now),
          ),
      ],
    );
  }
}
