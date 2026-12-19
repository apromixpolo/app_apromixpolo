import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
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
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: scheme.onSurfaceVariant,
    );
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Text('Días de la semana', style: theme.textTheme.titleMedium),
          Row(
            spacing: AppSpacing.sm,
            children: [
              for (final day in weekdayLabels.entries)
                Expanded(
                  child: _DayButton(
                    label: day.value,
                    selected: weekdays.contains(day.key),
                    onTap: () => onWeekdayChanged(
                      day.key,
                      !weekdays.contains(day.key),
                    ),
                  ),
                ),
            ],
          ),
          const Divider(),
          Row(
            spacing: AppSpacing.md,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Activar automáticamente a la hora elegida',
                      style: theme.textTheme.titleMedium,
                    ),
                    Text(
                      'La hora es obligatoria mientras esté activo',
                      style: muted,
                    ),
                  ],
                ),
              ),
              Switch(value: autoStart, onChanged: onAutoStartChanged),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Hora de la señal',
                  style: theme.textTheme.titleMedium,
                ),
              ),
              if (autoStart)
                Text(
                  'Obligatoria',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: scheme.primary,
                  ),
                ),
            ],
          ),
          InkWell(
            borderRadius: BorderRadius.circular(AppShapes.field),
            onTap: onPickTime,
            child: Container(
              height: AppSpacing.touchTarget + 4,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              decoration: BoxDecoration(
                color: scheme.surfaceContainer,
                borderRadius: BorderRadius.circular(AppShapes.field),
                border: Border.all(color: scheme.outlineVariant),
              ),
              child: Row(
                spacing: AppSpacing.md,
                children: [
                  Icon(Icons.schedule, color: scheme.primary),
                  Text(
                    time ?? 'Elegir hora',
                    style: time == null
                        ? theme.textTheme.bodyLarge?.copyWith(
                            color: scheme.onSurfaceVariant,
                          )
                        : AppNumbers.metric,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DayButton extends StatelessWidget {
  const _DayButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      selected: selected,
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: AppMotion.stateChange,
          height: AppSpacing.touchTarget,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? scheme.primary : scheme.surfaceContainer,
            borderRadius: BorderRadius.circular(AppShapes.field),
          ),
          child: Text(
            label,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: selected ? scheme.onPrimary : scheme.onSurfaceVariant,
                ),
          ),
        ),
      ),
    );
  }
}
