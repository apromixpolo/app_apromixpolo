import 'package:material_ui/material_ui.dart';

/// Confirms leaving a session early. Returns true to leave.
class FocusExitDialog extends StatelessWidget {
  const FocusExitDialog({super.key});

  static Future<bool?> show(BuildContext context) => showDialog<bool>(
        context: context,
        builder: (_) => const FocusExitDialog(),
      );

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('¿Salir de la sesión?'),
      content: const Text(
        'Se guardará el tiempo que llevas como sesión interrumpida. '
        'No hay castigo.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Seguir'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text('Salir'),
        ),
      ],
    );
  }
}
