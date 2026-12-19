import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../controller/usage_providers.dart';
import '../../controller/usage_view_controller.dart';

/// Asks for the usage access permission when it is missing.
class UsagePermissionCard extends ConsumerWidget {
  const UsagePermissionCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final access = ref.watch(usageAccessProvider).value;
    if (access != false) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: SectionCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.md,
          children: [
            const Text(
              'Para mostrar tu tiempo de uso necesito el acceso a datos '
              'de uso de Android. Los datos se quedan en tu teléfono.',
            ),
            FilledButton(
              onPressed: ref.read(usageViewProvider.notifier).openAccessSettings,
              child: const Text('Dar acceso a uso'),
            ),
          ],
        ),
      ),
    );
  }
}
