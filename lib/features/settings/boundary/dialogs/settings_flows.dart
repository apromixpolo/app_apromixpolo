import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../data/database/app_database.dart';
import '../../controller/settings_providers.dart';

/// Dialogs of the Settings page.
class SettingsFlows {
  const SettingsFlows._();

  /// Removing an app needs the 15 minute challenge, which is not built yet.
  static Future<void> explainRemoval(BuildContext context, AppData app) =>
      showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Quitar ${app.name}'),
          content: const Text(
            'Para quitar una app de la lista negra necesitas completar un '
            'reto de 15 minutos. Estará disponible pronto.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Entendido'),
            ),
          ],
        ),
      );

  /// Asks for confirmation and deletes everything the user created.
  static Future<void> deleteData(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Borrar mis datos'),
        content: const Text(
          'Se borrarán tus rutinas, rachas y registros de este dispositivo. '
          'No se puede deshacer.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Borrar'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await ref.read(userDataServiceProvider).deleteAll();
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tus datos se borraron.')),
      );
    }
  }
}
