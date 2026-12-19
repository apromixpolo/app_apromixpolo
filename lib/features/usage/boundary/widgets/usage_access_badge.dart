import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../controller/usage_providers.dart';

/// Reminder that access is active and the data stays on the phone.
class UsageAccessBadge extends ConsumerWidget {
  const UsageAccessBadge({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final access = ref.watch(usageAccessProvider).value;
    if (access != true) return const SizedBox.shrink();
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.lg),
      child: SectionCard(
        child: Row(
          spacing: AppSpacing.sm,
          children: [
            Icon(
              Icons.verified_user,
              size: 18,
              color: theme.colorScheme.primary,
            ),
            const Expanded(
              child: Text('Acceso a datos de uso · Solo en tu dispositivo'),
            ),
            Text(
              'Activo',
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
