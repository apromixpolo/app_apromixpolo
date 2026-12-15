import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/placeholder_view.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ajustes')),
      body: const PlaceholderView(
        title: 'Configuración',
        icon: Icons.settings,
        message: 'Aquí configurarás la app.',
      ),
    );
  }
}
