import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../controller/settings_providers.dart';
import '../dialogs/settings_flows.dart';
import 'settings_section.dart';

/// Android permissions and deleting the local data.
class SettingsPrivacySection extends ConsumerWidget {
  const SettingsPrivacySection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final permissions = ref.watch(permissionsProvider).value;
    final service = ref.read(permissionsServiceProvider);
    return SettingsSection(
      title: 'Permisos y privacidad',
      children: [
        _PermissionRow(
          icon: Icons.verified_user,
          title: 'Acceso a datos de uso',
          subtitle: 'Solo lectura local en tu Android',
          granted: permissions?.usageAccess,
          onGrant: service.openUsageAccess,
        ),
        _PermissionRow(
          icon: Icons.layers,
          title: 'Mostrar sobre otras apps',
          subtitle: 'Necesario para los avisos de scroll',
          granted: permissions?.overlay,
          onGrant: service.openOverlay,
        ),
        const Divider(height: 1),
        SettingsRow(
          title: 'Borrar mis datos',
          subtitle: 'Elimina rutinas, rachas y registros locales',
          trailing: OutlinedButton(
            style: OutlinedButton.styleFrom(
              foregroundColor: theme.colorScheme.error,
              side: BorderSide(color: theme.colorScheme.error),
            ),
            onPressed: () => SettingsFlows.deleteData(context, ref),
            child: const Text('Borrar'),
          ),
        ),
      ],
    );
  }
}

class _PermissionRow extends StatelessWidget {
  const _PermissionRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.granted,
    required this.onGrant,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  /// Null while it is being read.
  final bool? granted;
  final VoidCallback onGrant;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SettingsRow(
      title: title,
      subtitle: subtitle,
      trailing: granted == null
          ? null
          : granted!
              ? Text(
                  'Activo',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                )
              : FilledButton.tonal(
                  onPressed: onGrant,
                  child: const Text('Activar'),
                ),
    );
  }
}
