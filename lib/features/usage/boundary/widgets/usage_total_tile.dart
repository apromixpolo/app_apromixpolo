import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../shared/labels.dart';

/// Minutes of one class (helps, distracts, other) in the day card.
class UsageTotalTile extends StatelessWidget {
  const UsageTotalTile(
    this.icon,
    this.label,
    this.minutes, {
    super.key,
    required this.color,
  });

  final IconData icon;
  final String label;
  final int minutes;

  /// Same color as the part of the split bar it stands for.
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainer,
          borderRadius: BorderRadius.circular(AppShapes.field),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              spacing: AppSpacing.xs,
              children: [
                Icon(icon, size: 14, color: color),
                Flexible(
                  child: Text(
                    label,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
            Text(formatMinutes(minutes), style: AppNumbers.small),
          ],
        ),
      ),
    );
  }
}
