import 'package:material_ui/material_ui.dart';

import '../../../routines/routine_labels.dart';

/// Minutes of one class (helps, distracts, other) in the day card.
class UsageTotalTile extends StatelessWidget {
  const UsageTotalTile(this.icon, this.label, this.minutes, {super.key});

  final IconData icon;
  final String label;
  final int minutes;

  @override
  Widget build(BuildContext context) => Expanded(
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                spacing: 4,
                children: [Icon(icon, size: 14), Text(label)],
              ),
              Text(formatMinutes(minutes)),
            ],
          ),
        ),
      );
}
