import 'package:material_ui/material_ui.dart';

import '../../core/widgets/placeholder_view.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderView(
      title: 'Progreso',
      icon: Icons.insights,
      message: 'Aquí verás tu constancia.',
    );
  }
}
