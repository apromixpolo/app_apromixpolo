import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/section_card.dart';

/// Field for the minimum version of the routine.
class RoutineFormMinimumCard extends StatelessWidget {
  const RoutineFormMinimumCard({
    super.key,
    required this.controller,
    required this.titleStyle,
  });

  final TextEditingController controller;
  final TextStyle? titleStyle;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Text('Versión mínima (días difíciles)', style: titleStyle),
          TextFormField(controller: controller),
          const Text(
            'Tan pequeña que puedas cumplirla incluso con poca energía.',
          ),
        ],
      ),
    );
  }
}
