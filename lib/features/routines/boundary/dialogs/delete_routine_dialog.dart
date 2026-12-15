import 'package:material_ui/material_ui.dart';

/// Asks to confirm deleting a routine. Returns true if confirmed.
Future<bool> confirmDeleteRoutine(BuildContext context) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('¿Eliminar rutina?'),
      content: const Text(
        'Tu historial se conservará. Si hoy está pendiente, '
        'se quitará desde mañana.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Cancelar'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text('Eliminar'),
        ),
      ],
    ),
  );
  return confirmed == true;
}
