import 'package:material_ui/material_ui.dart';

import '../../entity/focus_models.dart';

/// Asks whether to configure the permissions needed to pause apps.
/// Returns true to configure, false to start without the pause, null to cancel.
class FocusPermissionDialog extends StatelessWidget {
  const FocusPermissionDialog({super.key, required this.missing});

  final FocusPermissions missing;

  static Future<bool?> show(BuildContext context, FocusPermissions missing) =>
      showDialog<bool>(
        context: context,
        builder: (_) => FocusPermissionDialog(missing: missing),
      );

  @override
  Widget build(BuildContext context) {
    final needed = [
      if (!missing.usageAccess) 'acceso a datos de uso',
      if (!missing.overlay) 'mostrar sobre otras apps',
    ].join(' y ');
    return AlertDialog(
      title: const Text('¿Activar la pausa de apps?'),
      content: Text(
        'Para pausar las apps que te distraen necesito: $needed. '
        'Primero te llevo a ajustes; luego vuelve y pulsa Iniciar.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Empezar sin pausa'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text('Configurar'),
        ),
      ],
    );
  }
}
