import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';

/// Step 2: the personal reason, saved only on the phone.
class OnboardingReasonStep extends StatelessWidget {
  const OnboardingReasonStep({super.key, required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.lg,
      children: [
        Text('Tu motivo', style: theme.textTheme.displayMedium),
        Text(
          '¿Por qué quieres mejorar tu disciplina? Lo verás cuando necesites '
          'recordar por qué empezaste.',
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        TextField(
          controller: controller,
          minLines: 4,
          maxLines: 8,
          maxLength: 300,
          textCapitalization: TextCapitalization.sentences,
          decoration: const InputDecoration(
            hintText: 'Quiero tener tiempo para mis metas y mis sueños.',
          ),
        ),
        Row(
          spacing: AppSpacing.sm,
          children: [
            Icon(
              Icons.lock_outline,
              size: 16,
              color: theme.colorScheme.onSurfaceVariant,
            ),
            Expanded(
              child: Text(
                'Solo se guarda en tu dispositivo.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
