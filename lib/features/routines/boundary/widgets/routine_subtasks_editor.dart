import 'package:material_ui/material_ui.dart';

import 'subtask_field.dart';

/// Header with the add button and one text field per subtask.
class RoutineSubtasksEditor extends StatelessWidget {
  const RoutineSubtasksEditor({
    super.key,
    required this.fields,
    required this.titleStyle,
    required this.onAdd,
    required this.onRemove,
  });

  final List<SubtaskField> fields;
  final TextStyle? titleStyle;
  final VoidCallback onAdd;
  final ValueChanged<SubtaskField> onRemove;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        Row(
          children: [
            Expanded(child: Text('Subtareas', style: titleStyle)),
            TextButton.icon(
              onPressed: onAdd,
              icon: const Icon(Icons.add),
              label: const Text('Añadir paso'),
            ),
          ],
        ),
        for (final (index, field) in fields.indexed)
          TextFormField(
            key: ObjectKey(field),
            controller: field.controller,
            decoration: InputDecoration(
              prefixText: '${index + 1}. ',
              suffixIcon: IconButton(
                icon: const Icon(Icons.close),
                tooltip: 'Quitar paso',
                onPressed: () => onRemove(field),
              ),
            ),
          ),
      ],
    );
  }
}
