import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../shared/labels.dart';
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
        spacing: AppSpacing.md,
        children: [
          Row(
            spacing: AppSpacing.md,
            children: [
              AppIcon(
                packageName: usage.app.packageName,
                name: name,
                size: 40,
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
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Text(formatMinutes(usage.minutes), style: AppNumbers.small),
            ],
          ),
          Row(
            spacing: AppSpacing.md,
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: usage.minutes / longest,
                    minHeight: 8,
                    backgroundColor: theme.colorScheme.surfaceContainerHighest,
                  ),
                ),
              ),
              Tag(icon: icon, label: label),
            ],
          ),
        ],
      ),
    );
  }
}
