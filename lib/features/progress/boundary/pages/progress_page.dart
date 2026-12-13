import 'package:material_ui/material_ui.dart';

import '../widgets/progress_body.dart';
import '../widgets/progress_tab_selector.dart';

/// Streak, weekly performance and timeline. The page watches nothing: the
/// tab selector and the body each read what they need.
class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: const [
        _Header(),
        SizedBox(height: 16),
        ProgressTabSelector(),
        SizedBox(height: 12),
        ProgressBody(),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Progreso',
          style: Theme.of(context)
              .textTheme
              .headlineMedium
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        const Text('Constancia y línea de tiempo'),
      ],
    );
  }
}
