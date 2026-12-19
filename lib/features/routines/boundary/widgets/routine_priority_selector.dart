import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../shared/labels.dart';

/// Priority options with the minutes of the recovery challenge.
class RoutinePrioritySelector extends StatelessWidget {
  const RoutinePrioritySelector({
    super.key,
    required this.priority,
    required this.onChanged,
  });

  final int priority;
  final ValueChanged<int> onChanged;

  static const _minutes = {1: 5, 2: 10, 3: 15};

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpacing.sm,
      children: [
        for (final value in priorityLabels.keys)
          Expanded(child: _option(context, value)),
      ],
    );
  }

  Widget _option(BuildContext context, int value) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final selected = priority == value;
    final color = selected ? scheme.onPrimaryContainer : scheme.onSurface;
    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: selected ? scheme.primaryContainer : scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppShapes.md),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => onChanged(value),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppShapes.md),
              border: Border.all(
                color: selected
                    ? scheme.primary
                    : scheme.outlineVariant.withValues(alpha: 0.4),
              ),
            ),
            child: Column(
              children: [
                Text(
                  priorityLabels[value]!,
                  style: theme.textTheme.labelLarge?.copyWith(color: color),
                ),
                Text(
                  '${_minutes[value]} min',
                  style: AppNumbers.small.copyWith(color: color),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
