import 'package:material_ui/material_ui.dart';

import '../../../../core/platform/usage_service.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../data/database/app_database.dart';

/// Apps linked to a routine: the ones that help, the blacklist with its
/// exceptions, and the ones marked as distracting for this routine.
class RoutineAppsSection extends StatelessWidget {
  const RoutineAppsSection({
    super.key,
    required this.titleStyle,
    required this.helps,
    required this.distracts,
    required this.blacklist,
    required this.exceptions,
    required this.askingException,
    required this.onAddHelps,
    required this.onAddDistracts,
    required this.onRemoveHelps,
    required this.onRemoveDistracts,
    required this.onAskException,
    required this.onAllowException,
    required this.onRemoveException,
    required this.onCancelException,
  });

  final TextStyle? titleStyle;
  final Map<String, InstalledApp> helps;
  final Map<String, InstalledApp> distracts;
  final List<AppData> blacklist;
  final Set<String> exceptions;

  /// Package of the blacklisted app whose exception is being asked.
  final String? askingException;
  final VoidCallback onAddHelps;
  final VoidCallback onAddDistracts;
  final ValueChanged<String> onRemoveHelps;
  final ValueChanged<String> onRemoveDistracts;
  final ValueChanged<String> onAskException;
  final ValueChanged<String> onAllowException;
  final ValueChanged<String> onRemoveException;
  final VoidCallback onCancelException;

  @override
  Widget build(BuildContext context) {
    final blacklisted = [
      for (final app in blacklist)
        if (!exceptions.contains(app.packageName)) app,
    ];
    final scheme = Theme.of(context).colorScheme;
    final asking =
        blacklist.where((a) => a.packageName == askingException).firstOrNull;
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Row(
            children: [
              Expanded(
                child: Text('Apps vinculadas a esta rutina', style: titleStyle),
              ),
              TextButton.icon(
                onPressed: onAddHelps,
                icon: const Icon(Icons.apps, size: 18),
                label: const Text('Ver todas'),
              ),
            ],
          ),
          const Row(
            spacing: 6,
            children: [
              Icon(Icons.thumb_up, size: 16),
              Expanded(child: Text('Contribuyen a esta rutina (selecciona)')),
            ],
          ),
          Wrap(
            spacing: 8,
            children: [
              for (final app in helps.values)
                InputChip(
                  avatar: AppIcon(
                    packageName: app.packageName,
                    name: app.name,
                    size: 24,
                  ),
                  label: Text('${app.name} · Ayuda'),
                  backgroundColor: scheme.primaryContainer,
                  side: BorderSide(color: scheme.primary),
                  deleteButtonTooltipMessage: 'Quitar',
                  onDeleted: () => onRemoveHelps(app.packageName),
                ),
              ActionChip(
                avatar: const Icon(Icons.add, size: 16),
                label: const Text('Añadir app'),
                onPressed: onAddHelps,
              ),
            ],
          ),
          const Divider(),
          const Row(
            spacing: 6,
            children: [
              Icon(Icons.block, size: 16),
              Expanded(child: Text('Lista negra · marcadas como "distrae"')),
            ],
          ),
          if (blacklist.isEmpty)
            const Text(
              'Aún no tienes apps en la lista negra. Puedes agregarlas '
              'desde Uso.',
            ),
          Wrap(
            spacing: 8,
            children: [
              for (final app in blacklisted)
                ActionChip(
                  avatar: AppIcon(
                    packageName: app.packageName,
                    name: app.name,
                    size: 24,
                  ),
                  label: Text('${app.name} · Distrae'),
                  backgroundColor: scheme.secondaryContainer,
                  side: BorderSide(color: scheme.secondary),
                  onPressed: () => onAskException(app.packageName),
                ),
              for (final app in blacklist)
                if (exceptions.contains(app.packageName))
                  ActionChip(
                    avatar: AppIcon(
                      packageName: app.packageName,
                      name: app.name,
                      size: 24,
                    ),
                    label: Text('${app.name} · Permitida'),
                    onPressed: () => onRemoveException(app.packageName),
                  ),
            ],
          ),
          if (asking != null)
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppShapes.field),
                border: Border.all(color: scheme.outline),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.sm,
                children: [
                  Text(
                    '¿Permitir una excepción para ${asking.name} en esta '
                    'rutina?',
                  ),
                  Row(
                    spacing: AppSpacing.sm,
                    children: [
                      Expanded(
                        child: FilledButton(
                          onPressed: () => onAllowException(asking.packageName),
                          child: const Text('Permitir excepción'),
                        ),
                      ),
                      TextButton(
                        onPressed: onCancelException,
                        child: const Text('Cancelar'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          const Divider(),
          Wrap(
            spacing: 8,
            children: [
              for (final app in distracts.values)
                InputChip(
                  avatar: AppIcon(
                    packageName: app.packageName,
                    name: app.name,
                    size: 24,
                  ),
                  label: Text('${app.name} · Distrae'),
                  backgroundColor: scheme.secondaryContainer,
                  side: BorderSide(color: scheme.secondary),
                  deleteButtonTooltipMessage: 'Quitar',
                  onDeleted: () => onRemoveDistracts(app.packageName),
                ),
              ActionChip(
                avatar: const Icon(Icons.add, size: 16),
                label: const Text('Marcar otra app que distrae'),
                onPressed: onAddDistracts,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
