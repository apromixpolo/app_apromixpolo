import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/section_card.dart';

/// Field for the minimum version of the routine.
class RoutineFormMinimumCard extends StatelessWidget {
  const RoutineFormMinimumCard({
    super.key,
    required this.controller,
    required this.titleStyle,
  });

  final TextEditingController controller;
  final TextStyle? titleStyle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Row(
            spacing: AppSpacing.sm,
            children: [
              Icon(Icons.bolt, color: theme.colorScheme.secondary),
              Expanded(
                child: Text(
                  'Versión mínima (días difíciles)',
                  style: titleStyle,
                ),
              ),
            ],
          ),
          TextFormField(controller: controller),
          Text(
            'Tan pequeña que puedas cumplirla incluso con poca energía.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
