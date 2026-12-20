import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import 'settings_section.dart';

/// Reminders and the length of the recovery challenges.
class SettingsChallengesSection extends StatelessWidget {
  const SettingsChallengesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SettingsSection(
      title: 'Notificaciones y retos',
      children: [
        const SettingsRow(
          title: 'Recordatorios de rutinas',
          subtitle: 'Señal serena a la hora elegida, sin presión. '
              'Próximamente.',
          trailing: Switch(value: false, onChanged: null),
        ),
        const SettingsRow(
          title: 'Duración de retos de recuperación',
          subtitle: 'Informativo · Se asigna según la prioridad de la rutina',
        ),
        Row(
          spacing: AppSpacing.sm,
          children: const [
            _Level('Baja', '5 min'),
            _Level('Media', '10 min'),
            _Level('Alta', '15 min'),
          ],
        ),
      ],
    );
  }
}

class _Level extends StatelessWidget {
  const _Level(this.label, this.duration);

  final String label;
  final String duration;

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
          children: [
            Text(
              label,
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            Text(duration, style: AppNumbers.small),
          ],
        ),
      ),
    );
  }
}
