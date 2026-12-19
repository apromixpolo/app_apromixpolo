import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/page_title.dart';
import '../../controller/usage_view_controller.dart';
import '../widgets/usage_access_badge.dart';
import '../widgets/usage_body.dart';
import '../widgets/usage_period_controls.dart';
import '../widgets/usage_permission_card.dart';

/// Screen time per day or week. The page itself only listens for the app
/// coming back to the foreground; each widget reads what it shows.
class UsagePage extends ConsumerStatefulWidget {
  const UsagePage({super.key});

  @override
  ConsumerState<UsagePage> createState() => _UsagePageState();
}

class _UsagePageState extends ConsumerState<UsagePage> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    // The user grants access in Android settings and comes back.
    _lifecycle = AppLifecycleListener(
      onResume: () => ref.read(usageViewProvider.notifier).refresh(),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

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
        PageTitle(title: 'Uso', subtitle: 'Tiempo de pantalla hoy'),
        SizedBox(height: AppSpacing.lg),
        UsagePeriodControls(),
        SizedBox(height: AppSpacing.lg),
        UsagePermissionCard(),
        UsageBody(),
        UsageAccessBadge(),
      ],
    );
  }
}
