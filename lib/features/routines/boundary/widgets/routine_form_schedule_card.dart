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
    required this.endTime,
    required this.onWeekdayChanged,
    required this.onAutoStartChanged,
    required this.onPickTime,
    required this.onPickEndTime,
    required this.onClearEndTime,
  });

  final Set<int> weekdays;
  final bool autoStart;
  final String? time;
  final String? endTime;
  final void Function(int day, bool selected) onWeekdayChanged;
  final ValueChanged<bool> onAutoStartChanged;
  final VoidCallback onPickTime;
  final VoidCallback onPickEndTime;
  final VoidCallback onClearEndTime;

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
          _TimeField(value: time, hint: 'Elegir hora', onTap: onPickTime),
          const Divider(),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Hora de fin', style: theme.textTheme.titleMedium),
                    Text(
                      'Opcional. Durante el periodo se pausan las apps de '
                      'la lista negra y las que te distraen en esta rutina.',
                      style: muted,
                    ),
                  ],
                ),
              ),
              if (endTime != null)
                TextButton(
                  onPressed: onClearEndTime,
                  child: const Text('Quitar'),
                ),
            ],
          ),
          _TimeField(
            value: endTime,
            hint: time == null ? 'Elige primero la hora' : 'Elegir hora de fin',
            onTap: time == null ? null : onPickEndTime,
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

class _TimeField extends StatelessWidget {
  const _TimeField({required this.value, required this.hint, required this.onTap});

  final String? value;
  final String hint;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return InkWell(
      borderRadius: BorderRadius.circular(AppShapes.field),
      onTap: onTap,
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
              value ?? hint,
              style: value == null
                  ? theme.textTheme.bodyLarge?.copyWith(
                      color: scheme.onSurfaceVariant,
                    )
                  : AppNumbers.metric,
            ),
          ],
        ),
      ),
    );
  }
}
