import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/section_card.dart';

/// Step 1: why the app exists and what it offers.
class OnboardingIdeaStep extends StatelessWidget {
  const OnboardingIdeaStep({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.lg,
      children: [
        Text('Constancia, no perfección', style: theme.textTheme.displayMedium),
        SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.md,
            children: [
              Row(
                spacing: AppSpacing.md,
                children: [
                  Icon(Icons.edit_note, color: theme.colorScheme.primary),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Por qué nació apromixpolo',
                          style: theme.textTheme.titleLarge,
                        ),
                        Text('De una necesidad real', style: muted),
                      ],
                    ),
                  ),
                ],
              ),
              Text(
                'Creé esta app porque también me costaba soltar el scroll '
                'infinito y terminaba frustrado cada vez que rompía una '
                'racha perfecta.',
                style: theme.textTheme.bodyLarge,
              ),
              Text(
                'No quería otra herramienta llena de culpa o castigos, sino '
                'un espacio sereno que respete los días difíciles con '
                'versiones mínimas y pausas conscientes.',
                style: theme.textTheme.bodyLarge,
              ),
            ],
          ),
        ),
        const _Feature(
          Icons.bolt,
          'Versión mínima en días bajos',
          'Un paso pequeño mantiene vivo el hábito',
        ),
        const _Feature(
          Icons.hourglass_bottom,
          'Avisos suaves de scroll',
          'Mensajes discretos o pausas según tu tiempo',
        ),
        const _Feature(
          Icons.psychology,
          'Aprender sin culparte',
          'Retos breves cuando algo te frena',
        ),
      ],
    );
  }
}

class _Feature extends StatelessWidget {
  const _Feature(this.icon, this.title, this.subtitle);

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(AppShapes.md),
      ),
      child: Row(
        spacing: AppSpacing.lg,
        children: [
          Icon(icon, color: theme.colorScheme.primary),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.titleMedium),
                Text(
                  subtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
