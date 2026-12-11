import 'package:material_ui/material_ui.dart';

/// Shown when the countdown ends. With a [routineName] it asks whether the
/// routine was completed and returns true if so.
class FocusFinishedDialog extends StatelessWidget {
  const FocusFinishedDialog({
    super.key,
    required this.isRest,
    required this.routineName,
  });

  final bool isRest;
  final String? routineName;

  static Future<bool?> show(
    BuildContext context, {
    required bool isRest,
    required String? routineName,
  }) =>
      showDialog<bool>(
        context: context,
        builder: (_) => FocusFinishedDialog(
          isRest: isRest,
          routineName: routineName,
        ),
      );

  @override
  Widget build(BuildContext context) {
    final name = routineName;
    return AlertDialog(
      title: Text(isRest ? 'Descanso terminado' : '¡Sesión terminada!'),
      content: Text(
        name == null
            ? 'Buen trabajo. Tómate un momento antes de seguir.'
            : '¿Completaste "$name"?',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(name == null ? 'Aceptar' : 'Todavía no'),
        ),
        if (name != null)
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Sí, completada'),
          ),
      ],
    );
  }
}
