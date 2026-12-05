import 'package:material_ui/material_ui.dart';

import '../../core/widgets/placeholder_view.dart';

class UsageScreen extends StatelessWidget {
  const UsageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderView(
      icon: Icons.hourglass_bottom,
      message: 'Aquí verás tu tiempo de uso.',
    );
  }
}
