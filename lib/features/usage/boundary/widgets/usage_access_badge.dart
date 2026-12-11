import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/section_card.dart';
import '../../controller/usage_providers.dart';

/// Reminder that access is active and the data stays on the phone.
class UsageAccessBadge extends ConsumerWidget {
  const UsageAccessBadge({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final access = ref.watch(usageAccessProvider).value;
    if (access != true) return const SizedBox.shrink();
    return const Padding(
      padding: EdgeInsets.only(top: 12),
      child: SectionCard(
        child: Row(
          spacing: 8,
          children: [
            Icon(Icons.verified_user, size: 18),
            Expanded(
              child: Text('Acceso a datos de uso · Solo en tu dispositivo'),
            ),
            Text('Activo'),
          ],
        ),
      ),
    );
  }
}
