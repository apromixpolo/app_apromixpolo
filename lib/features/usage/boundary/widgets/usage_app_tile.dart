import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/section_card.dart';
import '../../../routines/routine_labels.dart';
import '../../entity/app_class.dart';
import '../../entity/app_usage.dart';

/// One app in the day list.
class UsageAppTile extends StatelessWidget {
  const UsageAppTile({
    super.key,
    required this.usage,
    required this.longest,
    required this.onTap,
  });

  final AppUsage usage;
  final int longest;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final routine = usage.routineNames.isEmpty
        ? 'Sin rutina'
        : 'Rutina: ${usage.routineNames.join(', ')}';
    final (icon, label) = switch (usage.appClass) {
      AppClass.helps => (Icons.thumb_up, 'Ayuda'),
      AppClass.distracts => (Icons.block, 'Distrae'),
      AppClass.other => (Icons.apps, 'Otra'),
    };
    final name = usage.app.name;
    return SectionCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Row(
            spacing: 12,
            children: [
              CircleAvatar(
                backgroundColor: theme.colorScheme.surfaceContainerHighest,
                child: Text(name.isEmpty ? '?' : name[0].toUpperCase()),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: theme.textTheme.titleMedium),
                    Text(
                      usage.blacklisted ? '$routine · Lista negra' : routine,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Text(formatMinutes(usage.minutes)),
            ],
          ),
          Row(
            spacing: 12,
            children: [
              Expanded(
                child: LinearProgressIndicator(value: usage.minutes / longest),
              ),
              Tag(icon: icon, label: label),
            ],
          ),
        ],
      ),
    );
  }
}
