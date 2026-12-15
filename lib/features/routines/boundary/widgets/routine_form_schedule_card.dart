import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/section_card.dart';
import '../../../../shared/labels.dart';

/// Weekdays, automatic start and the time of the routine.
class RoutineFormScheduleCard extends StatelessWidget {
  const RoutineFormScheduleCard({
    super.key,
    required this.weekdays,
    required this.autoStart,
    required this.time,
    required this.onWeekdayChanged,
    required this.onAutoStartChanged,
    required this.onPickTime,
  });

  final Set<int> weekdays;
  final bool autoStart;
  final String? time;
  final void Function(int day, bool selected) onWeekdayChanged;
  final ValueChanged<bool> onAutoStartChanged;
  final VoidCallback onPickTime;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          const Text('Días de la semana'),
          Wrap(
            spacing: 6,
            children: [
              for (final day in weekdayLabels.entries)
                FilterChip(
                  showCheckmark: false,
                  label: Text(day.value),
                  selected: weekdays.contains(day.key),
                  onSelected: (selected) => onWeekdayChanged(day.key, selected),
                ),
            ],
          ),
          const Divider(),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Activar automáticamente a la hora elegida'),
            value: autoStart,
            onChanged: onAutoStartChanged,
          ),
          Row(
            children: [
              const Expanded(child: Text('Hora de la señal')),
              if (autoStart) const Text('Obligatoria'),
            ],
          ),
          OutlinedButton.icon(
            onPressed: onPickTime,
            icon: const Icon(Icons.schedule),
            label: Text(time ?? 'Elegir hora'),
          ),
        ],
      ),
    );
  }
}
