import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/platform/platform_providers.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/pill_tabs.dart';
import '../../../routines/boundary/dialogs/app_picker_sheet.dart';
import '../../controller/settings_providers.dart';
import '../../service/settings_service.dart';
import 'settings_section.dart';

/// Blacklisted apps and the daily limit they share.
class SettingsBlacklistSection extends ConsumerWidget {
  const SettingsBlacklistSection({super.key});

  Future<void> _add(BuildContext context, WidgetRef ref) async {
    final installed = await ref.read(installedAppsProvider.future);
    final taken = {
      for (final app in ref.read(blacklistedAppsProvider).value ?? const [])
        app.packageName,
    };
    if (!context.mounted) return;
    final picked = await showAppPicker(
      context,
      title: 'Lista negra',
      subtitle: 'Elige las apps que más te quitan tiempo.',
      apps: installed.where((a) => !taken.contains(a.packageName)).toList(),
    );
    if (picked == null) return;
    await ref.read(blacklistServiceProvider).add([
      for (final app in picked)
        (packageName: app.packageName, name: app.name),
    ]);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final apps = ref.watch(blacklistedAppsProvider).value ?? const [];
    final limit = ref.watch(dailyLimitMinutesProvider).value ?? 45;
    return SettingsSection(
      title: 'Lista negra',
      trailing: 'Marcadas como "distrae"',
      children: [
        Text(
          'Agregar apps es libre. Quitar una requiere completar un reto de '
          '15 minutos.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),
        InkWell(
          borderRadius: BorderRadius.circular(AppShapes.field),
          onTap: () => _add(context, ref),
          child: Container(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.xs,
              AppSpacing.xs,
              AppSpacing.xs,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppShapes.field),
              border: Border.all(color: scheme.outlineVariant),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Ej. X, Reddit, Twitch',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
                FilledButton.tonalIcon(
                  onPressed: () => _add(context, ref),
                  icon: const Icon(Icons.add),
                  label: const Text('Agregar'),
                ),
              ],
            ),
          ),
        ),
        for (final app in apps)
          Row(
            spacing: AppSpacing.md,
            children: [
              AppIcon(packageName: app.packageName, name: app.name, size: 36),
              Expanded(
                child: Text(app.name, style: theme.textTheme.titleMedium),
              ),
              TextButton(
                onPressed: () => context.push('/blacklist-removal/${app.id}'),
                child: const Text('Quitar'),
              ),
            ],
          ),
        const Divider(height: 1),
        SettingsRow(
          title: 'Límite diario compartido',
          subtitle: 'Tiempo total al día entre las apps de la lista negra',
          trailing: Text(
            '$limit min',
            style: AppNumbers.small.copyWith(color: scheme.primary),
          ),
        ),
        PillTabs<int>(
          tabs: [
            for (final option in SettingsService.dailyLimitOptions)
              PillTab(value: option, label: '$option min'),
          ],
          selected: limit,
          onSelected: ref.read(settingsServiceProvider).setDailyLimit,
        ),
      ],
    );
  }
}
