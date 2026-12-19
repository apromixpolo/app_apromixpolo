import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import 'today_overview_cards.dart';

/// Minutes of today inside a ring, with the percentage of the goal.
class TodayRingCard extends StatelessWidget {
  const TodayRingCard({
    super.key,
    required this.title,
    required this.percent,
    required this.minutes,
    required this.label,
    required this.detail,
  });

  final String title;
  final int percent;
  final int minutes;
  final String label;
  final String detail;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return OverviewCardFrame(
      title: title,
      trailing: Text(
        '$percent%',
        style: AppNumbers.small.copyWith(color: scheme.primary),
      ),
      children: [
        Row(
          spacing: AppSpacing.md,
          children: [
            SizedBox(
              width: 56,
              height: 56,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox.expand(
                    child: CircularProgressIndicator(
                      value: percent / 100,
                      strokeWidth: 5,
                      backgroundColor: scheme.surfaceContainerHighest,
                      color: scheme.secondary,
                    ),
                  ),
                  Text('${minutes}m', style: AppNumbers.small),
                ],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: theme.textTheme.titleMedium),
                  Text(
                    detail,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
