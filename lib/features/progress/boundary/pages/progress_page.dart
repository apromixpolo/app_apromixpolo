import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/page_title.dart';
import '../widgets/progress_body.dart';
import '../widgets/progress_tab_selector.dart';

/// Streak, weekly performance and timeline. The page watches nothing: the
/// tab selector and the body each read what they need.
class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.pageMargin,
        AppSpacing.sm,
        AppSpacing.pageMargin,
        AppSpacing.xl,
      ),
      children: const [
        PageTitle(title: 'Progreso', subtitle: 'Constancia y línea de tiempo'),
        SizedBox(height: AppSpacing.lg),
        ProgressTabSelector(),
        SizedBox(height: AppSpacing.lg),
        ProgressBody(),
      ],
    );
  }
}
