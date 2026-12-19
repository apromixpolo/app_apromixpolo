import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../shared/labels.dart';
import '../../controller/usage_view_controller.dart';
import '../../entity/app_usage.dart';

/// Detail of one app, with the option to add it to the blacklist.
class UsageAppSheet extends ConsumerWidget {
  const UsageAppSheet({super.key, required this.usage});

  final AppUsage usage;

  static Future<void> show(BuildContext context, AppUsage usage) =>
      showModalBottomSheet<void>(
        context: context,
        builder: (_) => UsageAppSheet(usage: usage),
      );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          Row(
            spacing: 12,
            children: [
              AppIcon(
                packageName: usage.app.packageName,
                name: usage.app.name,
                size: 48,
              ),
              Expanded(
                child: Text(
                  usage.app.name,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            ],
          ),
          Text(
            '${formatMinutes(usage.minutes)} este día',
            style: AppNumbers.small.copyWith(
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          if (usage.blacklisted)
            const Text(
              'Está en tu lista negra. Para quitarla necesitarás '
              'completar un reto de 15 minutos (próximamente).',
            )
          else ...[
            const Text(
              'Si la agregas a la lista negra, se contará como '
              'distracción y te avisaremos cuando la uses mucho.',
            ),
            FilledButton.icon(
              onPressed: () async {
                await ref
                    .read(usageViewProvider.notifier)
                    .addToBlacklist(usage);
                if (context.mounted) Navigator.pop(context);
              },
              icon: const Icon(Icons.block),
              label: const Text('Agregar a la lista negra'),
            ),
          ],
        ],
      ),
    );
  }
}
