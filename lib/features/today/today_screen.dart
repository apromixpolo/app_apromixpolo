import 'package:material_ui/material_ui.dart';

import '../../core/widgets/placeholder_view.dart';

class TodayScreen extends StatelessWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderView(
      icon: Icons.today,
      message: 'Aquí verás tus rutinas de hoy.',
    );
  }
}
