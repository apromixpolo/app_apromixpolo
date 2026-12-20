import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../controller/settings_providers.dart';
import '../widgets/settings_blacklist_section.dart';
import '../widgets/settings_challenges_section.dart';
import '../widgets/settings_notices_section.dart';
import '../widgets/settings_privacy_section.dart';
import '../widgets/settings_theme_section.dart';

/// Warnings, blacklist, limits, permissions and theme. The page only listens
/// for the app coming back to the foreground, to re-read the permissions.
class SettingsPage extends ConsumerStatefulWidget {
  const SettingsPage({super.key});

  @override
  ConsumerState<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends ConsumerState<SettingsPage> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: () => ref.invalidate(permissionsProvider),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: 72,
        leading: Padding(
          padding: const EdgeInsets.only(left: AppSpacing.sm),
          child: IconButton.filledTonal(
            style: IconButton.styleFrom(
              backgroundColor: scheme.surfaceContainerHigh,
              foregroundColor: scheme.onSurface,
            ),
            icon: const Icon(Icons.arrow_back),
            tooltip: 'Volver',
            onPressed: () => context.pop(),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Ajustes', style: theme.textTheme.headlineMedium),
            Text(
              'apromixpolo',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: AppSpacing.pageMargin),
            child: Tag(icon: Icons.smartphone, label: 'En tu dispositivo'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.pageMargin,
          AppSpacing.sm,
          AppSpacing.pageMargin,
          AppSpacing.xl,
        ),
        children: const [
          SettingsNoticesSection(),
          SizedBox(height: AppSpacing.lg),
          SettingsBlacklistSection(),
          SizedBox(height: AppSpacing.lg),
          SettingsChallengesSection(),
          SizedBox(height: AppSpacing.lg),
          SettingsPrivacySection(),
          SizedBox(height: AppSpacing.lg),
          SettingsThemeSection(),
        ],
      ),
    );
  }
}
