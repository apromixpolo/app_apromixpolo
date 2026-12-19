import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/section_card.dart';
import '../../controller/focus_providers.dart';
import '../../controller/focus_timer_controller.dart';
import '../../entity/focus_mode.dart';

/// Apps that will be paused during the current session.
class FocusBlockedAppsCard extends ConsumerWidget {
  const FocusBlockedAppsCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: scheme.onSurfaceVariant,
    );
    final (:mode, :routineId) = ref.watch(
      focusTimerProvider.select((s) => (mode: s.mode, routineId: s.routineId)),
    );
    final blocked = ref.watch(focusBlockedAppsProvider(routineId));
    final isRest = mode == FocusMode.rest;

    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.sm,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Apps limitadas ahora',
                  style: theme.textTheme.titleLarge,
                ),
              ),
              if (!isRest)
                Text(
                  '${blocked.length} en pausa',
                  style: AppNumbers.small.copyWith(color: scheme.primary),
                ),
            ],
          ),
          if (isRest)
            Text('Durante el descanso no se pausa ninguna app.', style: muted)
          else if (blocked.isEmpty)
            Text(
              'Aún no hay apps. Agrégalas a la lista negra desde Uso o '
              'a tu rutina.',
              style: muted,
            )
          else ...[
            Text(
              'Si abres una durante la sesión verás una pausa. '
              'Podrás continuar si de verdad lo necesitas.',
              style: muted,
            ),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                for (final app in blocked)
                  Chip(
                    avatar: AppIcon(
                      packageName: app.packageName,
                      name: app.name,
                      size: 24,
                    ),
                    label: Text(app.name),
                    backgroundColor: scheme.secondaryContainer,
                    side: BorderSide(color: scheme.secondary),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
