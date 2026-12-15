import 'package:material_ui/material_ui.dart';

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

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8,
      children: [
        for (final value in priorityLabels.keys) _option(context, value),
      ],
    );
  }

  Widget _option(BuildContext context, int value) {
    final scheme = Theme.of(context).colorScheme;
    const minutes = {1: 5, 2: 10, 3: 15};
    final selected = priority == value;
    return Expanded(
      child: Semantics(
        selected: selected,
        button: true,
        child: Card(
          color: selected ? scheme.primaryContainer : null,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => onChanged(value),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Column(
                children: [
                  if (selected) const Icon(Icons.check, size: 16),
                  Text(priorityLabels[value]!),
                  Text('${minutes[value]} min'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
