import 'package:material_ui/material_ui.dart';

import '../../core/widgets/placeholder_view.dart';

class FocusScreen extends StatelessWidget {
  const FocusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderView(
      icon: Icons.center_focus_strong,
      message: 'Aquí podrás concentrarte.',
    );
  }
}
